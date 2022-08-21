From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 21 Aug 2022 22:41:05 +0000
Message-ID: <168787.rc950909610@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r950909610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/hw-probe \
> +      $makeWrapperArgs
> +  '';
> +
> +  meta = with lib; {
> +    description = "Probe for hardware, check operability and find drivers";
> +    homepage = "github.com/linuxhw/hw-probe";

```suggestion
    homepage = "https://github.com/linuxhw/hw-probe";
```
