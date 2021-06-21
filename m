From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emuflight-configurator: init at 0.3.5
Date: Mon, 21 Jun 2021 09:42:17 +0000
Message-ID: <127524.rc655228695@nixpkgs.nixlore.dev>
In-Reply-To: <127524.patch.fac2f63654ec@nixpkgs.nixlore.dev>
References: <127524@nixpkgs.nixlore.dev> <127524.patch.fac2f63654ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127524#discussion_r655228695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/emuflight-configurator/default.nix b/pkgs/applications/science/robotics/emuflight-configurator/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    description = "The Emuflight flight control system configuration tool";
> +    longDescription = ''
> +      A crossplatform configuration tool for the Emuflight flight control system.
> +      Various types of aircraft are supported by the tool and by Emuflight, e.g.
> +      quadcopters, hexacopters, octocopters and fixed-wing aircraft.
> +      The application allows you to configure the Emuflight software running on any supported Emuflight target.
> +    '';
> +    homepage    = "https://github.com/emuflight/EmuConfigurator/wiki";

```suggestion
    homepage    = "https://github.com/emuflight/EmuConfigurator";
```
