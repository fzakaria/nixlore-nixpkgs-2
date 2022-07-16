From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 42.8.0.22907
Date: Sat, 16 Jul 2022 22:21:58 +0000
Message-ID: <181211.rc922726865@nixpkgs.nixlore.dev>
In-Reply-To: <181211@nixpkgs.nixlore.dev>
References: <181211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181211#discussion_r922726865
X-GitHub-Login: SuperSandro2000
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

Please swap meta and apssthru. meta should always be last.
