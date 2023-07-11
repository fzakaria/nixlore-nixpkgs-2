From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Tue, 11 Jul 2023 12:21:30 +0000
Message-ID: <242534.rc1259654879@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1258407885@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1258407885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1259654879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  version = "4.3.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/BloodHoundAD/BloodHound/releases/download/v${version}/BloodHound-linux-x64.zip";
> +    sha256 = "sha256-OtQNrbPGAw5WoDeli6+REcx9ajor0CeF89L7Gg44aB0=";
> +  };
> +
> +  rpath = lib.makeLibraryPath [

> The automatic patchelf hook fails, but I'll try the manual approach and once it's fixed, commit then squash.

How does it fail?
