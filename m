From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mob: init at v0.0.25
Date: Fri, 04 Sep 2020 20:28:11 +0000
Message-ID: <96854.rc483831290@nixpkgs.nixlore.dev>
In-Reply-To: <96854.patch.d151783b6154@nixpkgs.nixlore.dev>
References: <96854@nixpkgs.nixlore.dev> <96854.patch.d151783b6154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96854#discussion_r483831290
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mob/default.nix b/pkgs/applications/misc/mob/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.0.25";
> +  goPackagePath = "github.com/remotemobprogramming/mob";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "remotemobprogramming";
> +    repo = pname;
> +    sha256 = "sha256:1gs0mv4j66278srrck7llvi5gnfdqxz3a489qn5sx3mw46yx5q93";

```suggestion
    sha256 = "1gs0mv4j66278srrck7llvi5gnfdqxz3a489qn5sx3mw46yx5q93";
```
