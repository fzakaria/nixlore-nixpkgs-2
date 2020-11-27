From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.glab: init at 1.11.1
Date: Fri, 27 Nov 2020 06:09:38 +0000
Message-ID: <105044.rc531399514@nixpkgs.nixlore.dev>
In-Reply-To: <105044.rc531323627@nixpkgs.nixlore.dev>
References: <105044@nixpkgs.nixlore.dev> <105044.rc531323627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105044#discussion_r531399514
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/glab/default.nix b/pkgs/applications/version-management/git-and-tools/glab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  subPackages = [ "cmd/glab" ];
> +
> +  meta = with lib; {
> +    description = "An open-source GitLab command line tool";
> +    license = licenses.mit;
> +    homepage = "https://glab.readthedocs.io/";
> +    maintainers = with maintainers; [ freezeboy ];
> +    platforms = with platforms; unix;

Oh didn't notice that default value, should I inherit it or is the buildGo* injecting automatically ?
