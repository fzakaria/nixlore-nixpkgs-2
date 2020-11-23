From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 11:53:44 +0000
Message-ID: <104662.rc528649251@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528649251
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dirt/default.nix b/pkgs/applications/audio/dirt/default.nix
> @@ -1,19 +1,25 @@
> [...]
> -  name = "dirt-2018-01-01";
> +  pname = "dirt";
> +  version = "2018-01-01";
> +
>    src = fetchFromGitHub {
> -    repo = "Dirt";
>      owner = "tidalcycles";
> +    repo = "Dirt";

```suggestion
    repo = pname;
```

GitHub repo and owner names are case insensitive, so this should still work
