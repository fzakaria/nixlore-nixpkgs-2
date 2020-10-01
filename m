From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnadd: init at 1.0.0
Date: Thu, 01 Oct 2020 16:42:23 +0000
Message-ID: <99248.rc498380765@nixpkgs.nixlore.dev>
In-Reply-To: <99248.r500533030@nixpkgs.nixlore.dev>
References: <99248@nixpkgs.nixlore.dev> <99248.r500533030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99248#discussion_r498380765
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixadd/default.nix b/pkgs/tools/nix/nixadd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "JoeLancaster";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "120jxmvalcb68qhywa1izlimchgvzgjpbdsv907iyd9fpmwli7kf";
> +  };

NIT
```suggestion
  };

```
