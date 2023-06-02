From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenpaste: init at 1.3
Date: Fri, 02 Jun 2023 18:29:20 +0000
Message-ID: <235623.rc1214686253@nixpkgs.nixlore.dev>
In-Reply-To: <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
References: <235623@nixpkgs.nixlore.dev> <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235623#discussion_r1214686253
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/lenpaste/default.nix b/pkgs/servers/lenpaste/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  vendorSha256 = "sha256-PL0dysBn1+1BpZWFW/EUFJtqkabt+XN00YkAz8Yf2LQ=";
> +
> +  meta = with lib; {
> +    description = "Open source analogue of pastebin.com. There is its own API.";
> +    homepage = "https://git.lcomrade.su/root/lenpaste";
> +    license = licenses.agpl3;

Seems to be AGPL v3 or later, as the source files contain the necessary "_or (at your option) any later version_" section.

```suggestion
    license = licenses.agpl3Plus;
```
