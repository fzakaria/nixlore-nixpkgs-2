From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Mon, 28 Feb 2022 01:54:58 +0000
Message-ID: <162121.rc815533775@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.23554630946f@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.23554630946f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r815533775
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-thumbs/fix.patch b/pkgs/misc/tmux-plugins/tmux-thumbs/fix.patch
> @@ -0,0 +1,35 @@
> [...]
> +   tmux show -vg "@thumbs-${1}" 2> /dev/null
> + }
> +@@ -51,4 +38,4 @@ add-param upcase-command string
> + add-param multi-command  string
> + add-param osc52          boolean
> + 
> +-"${TMUX_THUMBS_BINARY}" "${PARAMS[@]}" || true
> ++@@replace-me@@ "${PARAMS[@]}" || true

Would you mind putting a more informative name such as `tmux-thumbs-bin`?
