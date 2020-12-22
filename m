From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: lego run when account is missing
Date: Tue, 22 Dec 2020 10:53:00 +0000
Message-ID: <101482.c749480060@nixpkgs.nixlore.dev>
In-Reply-To: <101482@nixpkgs.nixlore.dev>
References: <101482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101482#issuecomment-749480060
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to propose the back port waits until #106857 is ready, as this PR alone does not fix account creation race conditions. However, it could be argued that has always been an issue so there's no harm in back porting it now. I'll let someone else cast the deciding vote.
