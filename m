From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 42.8.0.22907
Date: Sun, 17 Jul 2022 10:57:25 +0000
Message-ID: <181211.rc922813822@nixpkgs.nixlore.dev>
In-Reply-To: <181211.rc922726865@nixpkgs.nixlore.dev>
References: <181211@nixpkgs.nixlore.dev> <181211.rc922726865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181211#discussion_r922813822
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex.nix b/pkgs/applications/networking/instant-messengers/webex.nix
> @@ -0,0 +1,175 @@
> [...]
> +    homepage = "https://webex.com/";
> +    downloadPage = "https://www.webex.com/downloads.html";
> +    license = licenses.unfree;
> +    maintainers = with lib.maintainers; [ uvnikita ];
> +    platforms = [ "x86_64-linux" ];
> +  };
> +
> +  passthru.updateScript = writeScript "webex-update-script" ''

done
