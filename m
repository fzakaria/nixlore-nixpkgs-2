From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.google-auth: Fix tests after removing pyopenssl
Date: Wed, 06 Jul 2022 07:06:59 +0000
Message-ID: <180301.c1175859334@nixpkgs.nixlore.dev>
In-Reply-To: <180301@nixpkgs.nixlore.dev>
References: <180301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180301#issuecomment-1175859334
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the build regression only appear on the `staging-next` branch so far, I'll assume that the fix should also be targeted there.

@ofBorg build python3Packages.google-auth
