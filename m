From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Tue, 23 Jun 2020 22:32:40 +0000
Message-ID: <91255.rc444544754@nixpkgs.nixlore.dev>
In-Reply-To: <91255.rc443264367@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.rc443264367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r444544754
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ] ++ libs;
> +
> +  src = fetchurl {
> +    url = "https://github.com/icsharpcode/AvaloniaILSpy/releases/download/v${version}/ILSpy-linux-x64-Release.zip";
> +    sha256 = "1p1fkdkpbcqj2q4n7y241lzx98w33vmh4n2gahw7lbrrg1p7rxxa";
> +  };
> +
> +  installPhase = ''

Hi, and thanks for reviewing! I didn't build from source because I don't need it, it's more work, and I don't even have any other platforms to test things.
