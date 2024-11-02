From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink1-tool: 2.2.0 -> 2.3.0
Date: Sat, 02 Nov 2024 09:52:47 +0000
Message-ID: <184895.rc1826537439@nixpkgs.nixlore.dev>
In-Reply-To: <184895.patch.d7c198d34c35@nixpkgs.nixlore.dev>
References: <184895@nixpkgs.nixlore.dev> <184895.patch.d7c198d34c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184895#discussion_r1826537439
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/blink1-tool/default.nix b/pkgs/tools/misc/blink1-tool/default.nix
> @@ -3,44 +3,57 @@
> [...]
> +    };
> +  };
> +
>    meta = with lib; {
>      description = "Command line client for the blink(1) notification light";
>      homepage = "https://blink1.thingm.com/";
>      license = with licenses; [ cc-by-sa-40 ];
>      maintainers = with maintainers; [ cransom ];

```suggestion
  meta = {
    description = "Command line client for the blink(1) notification light";
    homepage = "https://blink1.thingm.com/";
    license = with lib.licenses; [ cc-by-sa-40 ];
    maintainers = with lib.maintainers; [ cransom ];
```
