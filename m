From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamsket: init at 0.6.5
Date: Thu, 13 Jul 2023 14:18:08 +0000
Message-ID: <243136.rc1262632242@nixpkgs.nixlore.dev>
In-Reply-To: <243136.patch.acd9a32b88cd@nixpkgs.nixlore.dev>
References: <243136@nixpkgs.nixlore.dev> <243136.patch.acd9a32b88cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243136#discussion_r1262632242
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hamsket/default.nix b/pkgs/applications/networking/instant-messengers/hamsket/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    description = "A free and open source messaging and emailing app that combines common web applications into one";
> +    homepage = "https://github.com/TheGoddessInari/hamsket";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ nova-madeline ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with lib.sourceTypes;  [ binaryNativeCode ];

```suggestion
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```

Strange. Usually ofborg complains about extra spaces.
