From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Mon, 26 Apr 2021 09:48:51 +0000
Message-ID: <106465.rc620141753@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.12368c04d121@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.12368c04d121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r620141753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc-scripts/default.nix b/pkgs/tools/networking/vpnc-scripts/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    wrapProgram $out/bin/vpnc-script \
> +      --set OS ${os} \
> +      --prefix PATH : "${lib.makeBinPath [ nettools gawk openresolv coreutils gnugrep ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "script for vpnc to configure the network routing and name service";
> +    homepage = "http://www.infradead.org/openconnect/";

```suggestion
    homepage = "https://www.infradead.org/openconnect/";
```
