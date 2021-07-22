From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at version 41.7.0.19440
Date: Thu, 22 Jul 2021 00:36:32 +0000
Message-ID: <129851.rc674431093@nixpkgs.nixlore.dev>
In-Reply-To: <129851.patch.29d6b2257a6e@nixpkgs.nixlore.dev>
References: <129851@nixpkgs.nixlore.dev> <129851.patch.29d6b2257a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129851#discussion_r674431093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${libPath}" \
> +      opt/Webex/bin/CiscoCollabHost \
> +      opt/Webex/bin/CiscoCollabHostCef \
> +      opt/Webex/bin/CiscoCollabHostCefWM \
> +      opt/Webex/bin/WebexFileSelector \
> +      opt/Webex/bin/pxgsettings
> +    echo "Patching libraries"

```suggestion
```
