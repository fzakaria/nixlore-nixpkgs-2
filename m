From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-zigbuild: init at 0.12.0
Date: Wed, 07 Sep 2022 21:33:34 +0000
Message-ID: <190165.rc965319078@nixpkgs.nixlore.dev>
In-Reply-To: <190165.patch.8f51aaae0cf2@nixpkgs.nixlore.dev>
References: <190165@nixpkgs.nixlore.dev> <190165.patch.8f51aaae0cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190165#discussion_r965319078
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-zigbuild/default.nix b/pkgs/development/tools/rust/cargo-zigbuild/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +      --prefix PATH : ${zig}/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to compile Cargo project with zig as linker";
> +    homepage = "https://github.com/messense/cargo-zigbuild";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ figsoda ];

Pretty sure this can also build on Darwin.
```suggestion
    maintainers = with maintainers; [ figsoda ];
    platforms = platforms.unix;
```
