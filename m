From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc should be patched to look for /etc/protocols in /nix/store
Date: Wed, 26 May 2021 08:13:00 +0000
Message-ID: <124401.c848564756@nixpkgs.nixlore.dev>
In-Reply-To: <124401@nixpkgs.nixlore.dev>
References: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401#issuecomment-848564756
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't expect people really need to change this often in practice and years old version would typically suffice, but for those reasons I understand that it may be appealing to add runtime configurability by an environment variable (and keep the same default if it's not defined).
