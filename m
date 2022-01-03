From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrgen: init at 0.4.0-beta
Date: Mon, 03 Jan 2022 16:05:31 +0000
Message-ID: <152813.rc777565428@nixpkgs.nixlore.dev>
In-Reply-To: <152813.rc777558933@nixpkgs.nixlore.dev>
References: <152813@nixpkgs.nixlore.dev> <152813.rc777558933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152813#discussion_r777565428
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adrgen/default.nix b/pkgs/tools/misc/adrgen/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  passthru.tests.version = testVersion {
> +    package = adrgen;
> +    command = "adrgen version";
> +    version = "v${version}";
> +  };
> +
> +  meta = with lib; {

Huh, I could've sworn I added one. Should be good now tho :+1:
