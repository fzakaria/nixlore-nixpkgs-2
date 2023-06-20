From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Update sandboxing check
Date: Tue, 20 Jun 2023 21:50:39 +0000
Message-ID: <238575.rc1235930672@nixpkgs.nixlore.dev>
In-Reply-To: <238575.rc1235799875@nixpkgs.nixlore.dev>
References: <238575@nixpkgs.nixlore.dev> <238575.rc1235799875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238575#discussion_r1235930672
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -14,7 +14,9 @@ For new packages please briefly describe the package or provide a link to its ho
>    - [ ] aarch64-linux
>    - [ ] x86_64-darwin
>    - [ ] aarch64-darwin
> -- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
> +- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
> +  - [ ] `sandbox = relaxed`
> +  - [ ] `sandbox = true`

Both of those are answered by not checking either option, much like it is now.
