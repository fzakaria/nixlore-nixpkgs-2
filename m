From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] itch: init at version v1.24.0
Date: Tue, 19 Jan 2021 20:37:03 +0000
Message-ID: <110012.rc560479562@nixpkgs.nixlore.dev>
In-Reply-To: <110012.patch.49b4917e6b28@nixpkgs.nixlore.dev>
References: <110012@nixpkgs.nixlore.dev> <110012.patch.49b4917e6b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110012#discussion_r560479562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/itchio/itch-setup/archive/${version}.tar.gz";
> +    sha256 = "1fwjg5wiyf0rjnwcxabyk05q1k8k6hj53vh1q2xz49y4fwq9sv1i";
> +  };
> +
> +  buildInputs = [
> +    makeWrapper nodejs go glib
> +  ];

```suggestion
  buildInputs = [
    nodejs go glib
  ];
```
