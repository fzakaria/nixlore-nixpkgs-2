From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: init at 1.1.3
Date: Sun, 09 Jul 2023 01:17:16 +0000
Message-ID: <242089.rc1257394023@nixpkgs.nixlore.dev>
In-Reply-To: <242089.rc1256118496@nixpkgs.nixlore.dev>
References: <242089@nixpkgs.nixlore.dev> <242089.rc1256118496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242089#discussion_r1257394023
X-GitHub-Login: Enzime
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

That's me, happy to help maintain some of these macOS DMG-based derivations
