From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Sat, 27 Feb 2021 15:00:57 +0000
Message-ID: <91255.rc584136470@nixpkgs.nixlore.dev>
In-Reply-To: <91255.rc525731944@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.rc525731944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r584136470
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = ".NET assembly browser and decompiler";
> +    homepage = https://github.com/icsharpcode/AvaloniaILSpy;
> +    platforms = [ "x86_64-linux" ];
> +    license = [ licenses.mit ];
> +    maintainers = [ maintainers.mausch ];

Applied in 346fb17481dcfdfdea314f06422ba7df80070234
