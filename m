From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systeroid: init at 0.1.1
Date: Sat, 25 Feb 2023 13:36:37 +0000
Message-ID: <173806.c1445122030@nixpkgs.nixlore.dev>
In-Reply-To: <173806@nixpkgs.nixlore.dev>
References: <173806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173806#issuecomment-1445122030
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why these version overrides inside `linux-doc`?  Removing them would fix the builds of these two packages in current `staging-next` (PR #216499)  Failure on Hydra: https://hydra.nixos.org/build/210096444
