From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qhyccd_sdk: init at 23.09.06
Date: Wed, 13 Sep 2023 10:03:09 +0000
Message-ID: <254714.rc1324282799@nixpkgs.nixlore.dev>
In-Reply-To: <254714@nixpkgs.nixlore.dev>
References: <254714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254714#discussion_r1324282799
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhyccd_sdk/package.nix b/pkgs/by-name/qh/qhyccd_sdk/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  uninstallPhase = ''
> +    cd sdk_${archSuffix}_${version}
> +    sudo ./uninstall.sh
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.qhyccd.com/html/prepub/log_en.html";
> +    description = "A software development kit for interfacing with QHYCCD astronomy cameras, including libraries and sample code. Non-commercial use only.";

```suggestion
    description = "A software development kit for interfacing with QHYCCD astronomy cameras, including libraries and sample code";
```
