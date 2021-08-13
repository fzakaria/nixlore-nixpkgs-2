From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.6 -> 21.1.7
Date: Fri, 13 Aug 2021 12:53:31 +0000
Message-ID: <133617.c898437349@nixpkgs.nixlore.dev>
In-Reply-To: <133617@nixpkgs.nixlore.dev>
References: <133617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133617#issuecomment-898437349
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mesa isn't such a large rebuild anymore. As a compromise, we typically target `staging-next` nowadays. (actually "we" meant `@primeos` in practice)

Hmm, that makes me a bit uncomfortable, since the manual says

> It must only see non-breaking commits that are fixing issues blocking it from being merged into the `master` branch.

Are the staging next mergers okay with it?
