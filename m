From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] R: 4.2.3 -> 4.3.0
Date: Mon, 01 May 2023 22:58:05 +0000
Message-ID: <229295.c1530500463@nixpkgs.nixlore.dev>
In-Reply-To: <229295@nixpkgs.nixlore.dev>
References: <229295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229295#issuecomment-1530500463
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update, however we're in the middle of a release cycle and I've been holding off on this for that reason. Also, we do these package bumps against the r-updates branch not master so the tree is built by hydra and we can ensure the ecosystem is in a good state. Finally as this is a major change there needs to be an entry in the release notes (for 23.11 post release).

@bcdarwin fyi
