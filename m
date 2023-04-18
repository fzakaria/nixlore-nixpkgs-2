From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-emoji-linux: init at 2.22.8.79-1
Date: Tue, 18 Apr 2023 12:29:02 +0000
Message-ID: <226690.rc1169961816@nixpkgs.nixlore.dev>
In-Reply-To: <226690.rc1169948030@nixpkgs.nixlore.dev>
References: <226690@nixpkgs.nixlore.dev> <226690.rc1169948030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226690#discussion_r1169961816
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/whatsapp-emoji/default.nix b/pkgs/data/fonts/whatsapp-emoji/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "WhatsApp Emoji for GNU/Linux";
> +    homepage = "https://github.com/dmlls/whatsapp-emoji-linux";
> +    maintainers = [ lib.maintainers.lucasew ];
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    license = lib.licenses.asl20;

done
