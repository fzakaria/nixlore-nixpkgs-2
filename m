From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Wed, 22 Feb 2023 01:51:10 +0000
Message-ID: <217402.rc1113743954@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1113734448@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1113734448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1113743954
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xborders/default.nix b/pkgs/applications/window-managers/xborders/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    description = "Active window border replacement for window managers.";
> +    homepage = "https://github.com/deter0/xborder";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ elnudev ];
> +    platforms = platforms.linux;
> +  };

Is this necessary? In my previous packaging PRs this wasn't an issue, it seems overly verbose without the `with lib;`. I think most of the package derivations in nixpkgs I've looked at so far do it this way.
