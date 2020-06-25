From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman package is missing conmon and runc dependencies
Date: Thu, 25 Jun 2020 02:11:02 +0000
Message-ID: <91391.c649171102@nixpkgs.nixlore.dev>
In-Reply-To: <91391@nixpkgs.nixlore.dev>
References: <91391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91391#issuecomment-649171102
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that worked. I could swear I didn't see those wrappers when I did `nix-env --query --available ".*(buildah|podman).*"`, but hey, I could have written that wrongly :roll_eyes:

Thanks for pointing those out. I think this is not an issue with the packages, but something I didn't know :man_shrugging:
