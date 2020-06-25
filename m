From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] igraph: 0.7.1 -> 0.8.2
Date: Thu, 25 Jun 2020 17:11:29 +0000
Message-ID: <91473.c649709037@nixpkgs.nixlore.dev>
In-Reply-To: <91473@nixpkgs.nixlore.dev>
References: <91473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91473#issuecomment-649709037
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fine to disable the tests on aarch64 if *only* the tests are broken. If the package doesn't work there or isn't supported there, we should restrict `meta.platforms`.
