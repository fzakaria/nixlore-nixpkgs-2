From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: init at 1.1.3
Date: Fri, 07 Jul 2023 16:43:14 +0000
Message-ID: <242089.rc1256118496@nixpkgs.nixlore.dev>
In-Reply-To: <242089.patch.51e063780d8f@nixpkgs.nixlore.dev>
References: <242089@nixpkgs.nixlore.dev> <242089.patch.51e063780d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242089#discussion_r1256118496
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/caffeine/default.nix b/pkgs/tools/misc/caffeine/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = with lib; {
> +    description = "Don't let your Mac fall asleep";
> +    homepage = "https://intelliscapesolutions.com/apps/caffeine";
> +    license = licenses.mit;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ emilytrau Enzime ];
> +    platforms = platforms.darwin;
> +  };

```suggestion
  meta = {
    description = "Don't let your Mac fall asleep";
    homepage = "https://intelliscapesolutions.com/apps/caffeine";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ emilytrau Enzime ];
    platforms = lib.platforms.darwin;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
 };
```

P.S.:  who is Enzime?
