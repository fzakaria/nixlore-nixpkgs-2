From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gbar: init at unstable-2023-09-21
Date: Fri, 29 Sep 2023 22:13:39 +0000
Message-ID: <257557.rc1341829715@nixpkgs.nixlore.dev>
In-Reply-To: <257557.patch.131661dee419@nixpkgs.nixlore.dev>
References: <257557@nixpkgs.nixlore.dev> <257557.patch.131661dee419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257557#discussion_r1341829715
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gb/gbar/package.nix b/pkgs/by-name/gb/gbar/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Blazingly fast status bar written with GTK";
> +    homepage = "https://github.com/scorpion-26/gBar";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ocfox ];
> +    mainProgram = "gBar";
> +    platforms = platforms.all;

The `buildInputs` looks pretty much Linux-only, though. Did upstream declare support for macOS or BSD?
