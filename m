From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: 1.3.2 -> 1.4.5
Date: Sun, 08 Nov 2020 03:21:22 +0000
Message-ID: <103105.c723525079@nixpkgs.nixlore.dev>
In-Reply-To: <103105@nixpkgs.nixlore.dev>
References: <103105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103105#issuecomment-723525079
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update depends on the `libhandy` upgrade made in #98316. For some reason I only saw that in `staging-next`, but I see that it's in `staging` as well; should this change target `staging` instead?

Not sure why there was a build failure, it built locally for me. I'm rebuilding against `staging` now to double check.
