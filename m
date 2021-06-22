From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emuflight-configurator: init at 0.3.5
Date: Tue, 22 Jun 2021 08:09:15 +0000
Message-ID: <127524.rc655979893@nixpkgs.nixlore.dev>
In-Reply-To: <127524.patch.fac2f63654ec@nixpkgs.nixlore.dev>
References: <127524@nixpkgs.nixlore.dev> <127524.patch.fac2f63654ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127524#discussion_r655979893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/emuflight-configurator/default.nix b/pkgs/applications/science/robotics/emuflight-configurator/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  inherit pname;
> +  version = "0.3.5";
> +  src = fetchurl {
> +    url = "https://github.com/emuflight/EmuConfigurator/releases/download/${version}/emuflight-configurator_${version}_linux64.zip";
> +    sha256 = "d55bdc52cf93d58c728ccb296ef912a5fc0f42c57ed95f3ded5f85d1c10838c4";
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook unzip copyDesktopItems];

```suggestion
  nativeBuildInputs = [ wrapGAppsHook unzip copyDesktopItems ];
```
