From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] airsonic-advanced: init at 11.0.0-SNAPSHOT.20211116202136
Date: Tue, 30 Nov 2021 19:22:19 +0000
Message-ID: <146476.rc759590535@nixpkgs.nixlore.dev>
In-Reply-To: <146476.patch.0c359f5a428e@nixpkgs.nixlore.dev>
References: <146476@nixpkgs.nixlore.dev> <146476.patch.0c359f5a428e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146476#discussion_r759590535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/airsonic-advanced/default.nix b/pkgs/servers/misc/airsonic-advanced/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "11.0.0-SNAPSHOT.20211116202136";
> +
> +  src = fetchurl {
> +    url = "https://github.com/airsonic-advanced/airsonic-advanced/releases/download/${version}/airsonic.war";
> +    sha256 = "sha256-soLnjltoATjqNHRpcVcqiTSQGJwSSzxwKEMk/cr42YU=";
> +  };
> +
> +  buildCommand = ''

```suggestion
  installPhase = ''
```
we are not building anything
