From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcontrolcenter: init at 0.4.1
Date: Thu, 09 Nov 2023 14:43:05 +0000
Message-ID: <251816.rc1388107239@nixpkgs.nixlore.dev>
In-Reply-To: <251816.patch.78b494c6a154@nixpkgs.nixlore.dev>
References: <251816@nixpkgs.nixlore.dev> <251816.patch.78b494c6a154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251816#discussion_r1388107239
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mcontrolcenter/derivation.nix b/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
> @@ -0,0 +1,62 @@
> [...]
> +    echo "Name=mcontrolcenter.helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    echo "Exec=$out/libexec/mcontrolcenter-helper" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +    echo "User=root" >> $out/share/dbus-1/system-services/mcontrolcenter.helper.service
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/dmitry-s93/MControlCenter";
> +    description = "An application that allows you to change the settings of MSI laptops running Linux.";

```suggestion
    description = "Tool to change the settings of MSI laptops running Linux";
```
