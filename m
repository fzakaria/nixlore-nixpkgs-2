From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Mon, 19 Oct 2020 03:15:16 +0000
Message-ID: <100350.rc507398767@nixpkgs.nixlore.dev>
In-Reply-To: <100350.patch.abb7f225ecbb@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.patch.abb7f225ecbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r507398767
X-GitHub-Login: AndersonTorres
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

`homepage` includes double quotes:

```suggestion
    homepage = "https://github.com/gabrie30/ghorg";
```
