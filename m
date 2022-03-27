From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reicast: remove && flycast: init at 1.2
Date: Sun, 27 Mar 2022 14:15:26 +0000
Message-ID: <163209.rc835914075@nixpkgs.nixlore.dev>
In-Reply-To: <163209.patch.fd50b8692083@nixpkgs.nixlore.dev>
References: <163209@nixpkgs.nixlore.dev> <163209.patch.fd50b8692083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163209#discussion_r835914075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/flycast/default.nix b/pkgs/applications/emulators/flycast/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "flyinghead";
> +    repo = "flycast";
> +    rev = "v${version}";
> +    sha256 = "sha256-MzHAGK++oukIs84OR/l6gBwCJssdi8Iyte5Rtro2+Q0=";
> +    fetchSubmodules = true;

Did you make sure we use our SDL?
