From: "bootstrap-prime" <bootstrap-prime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bisected Regression: XWayland Broken
Date: Sat, 16 Jul 2022 17:36:22 +0000
Message-ID: <171320.c1186248197@nixpkgs.nixlore.dev>
In-Reply-To: <171320@nixpkgs.nixlore.dev>
References: <171320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171320#issuecomment-1186248197
X-GitHub-Login: bootstrap-prime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced this with sway, I did not have success reverting xwayland to the old version. I did have success overriding it to v22.1.3, which is a little bit newer than nixpkgs' xwayland. xwayland works properly-ish now.
