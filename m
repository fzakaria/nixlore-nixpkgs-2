From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman package is missing conmon and runc dependencies
Date: Wed, 24 Jun 2020 11:45:45 +0000
Message-ID: <91391.c648770850@nixpkgs.nixlore.dev>
In-Reply-To: <91391@nixpkgs.nixlore.dev>
References: <91391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91391#issuecomment-648770850
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env --install podman-wrapper buildah-wrapper` or `nix-env --install -A nixpkgs.podman -A nixpkgs.buildah` should install the wrappers that include the dependencies.
