From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Mon, 19 Oct 2020 07:23:19 +0000
Message-ID: <100350.rc507525836@nixpkgs.nixlore.dev>
In-Reply-To: <100350.rc507398767@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.rc507398767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r507525836
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghorg/default.nix b/pkgs/applications/version-management/git-and-tools/ghorg/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    cp sample-conf.yaml $HOME/.config/ghorg/conf.yaml
> +  '';
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "ghorg allows you to quickly clone all of an orgs, or users repos into a single directory";
> +    homepage = https://github.com/gabrie30/ghorg;

:man_facepalming: oops... many of these points I had covered before. Totally missed em. Thanks for that extra time you put in to get this merge-ready :pray:
