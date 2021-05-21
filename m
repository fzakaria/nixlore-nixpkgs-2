From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pr-tracker: init at 1.0.0
Date: Fri, 21 May 2021 20:36:02 +0000
Message-ID: <123914.rc637218942@nixpkgs.nixlore.dev>
In-Reply-To: <123914.rc637201097@nixpkgs.nixlore.dev>
References: <123914@nixpkgs.nixlore.dev> <123914.rc637201097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123914#discussion_r637218942
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pr-tracker/default.nix b/pkgs/servers/pr-tracker/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    description = "Nixpkgs pull request channel tracker";
> +    longDescription = ''
> +      A web server that displays the path a Nixpkgs pull request will take
> +      through the various release channels.
> +    '';
> +    platforms = platforms.linux;
> +    homepage = "https://git.qyliss.net/pr-tracker";
> +    license = licenses.mit;

:facepalm: that's what I get from copying from another package. Should be fixed now.
