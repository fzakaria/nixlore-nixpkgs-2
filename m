From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildrustPackage doesn't have pkgconfig in path anymore and fails to build crates with native dependencies
Date: Wed, 01 Jul 2020 09:29:24 +0000
Message-ID: <91775.c652306446@nixpkgs.nixlore.dev>
In-Reply-To: <91775@nixpkgs.nixlore.dev>
References: <91775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91775#issuecomment-652306446
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp just verified on latest `master` (27f107dc012) that putting `pkgconfig` into `nativeBuildInputs` fixes your issue.
