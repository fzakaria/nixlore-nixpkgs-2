From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot rewrites all boot files on every rebuild.
Date: Sat, 06 May 2023 20:19:13 +0000
Message-ID: <226168.c1537216377@nixpkgs.nixlore.dev>
In-Reply-To: <226168@nixpkgs.nixlore.dev>
References: <226168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226168#issuecomment-1537216377
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we stuff the secrets into, say, `/boot/secrets`, so that we'll clean `/boot/secrets` always and `/boot/EFI`, ehh, not always?
