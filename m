From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate: init at 21.11.5
Date: Sun, 14 Nov 2021 21:10:27 +0000
Message-ID: <145153.rc748909971@nixpkgs.nixlore.dev>
In-Reply-To: <145153.rc748901896@nixpkgs.nixlore.dev>
References: <145153@nixpkgs.nixlore.dev> <145153.rc748901896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145153#discussion_r748909971
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stargate/default.nix b/pkgs/applications/audio/stargate/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +    sha256 = "sha256-d5ZuDCyq9gvfZvq57XHKEq0pvi+dWgz6z34kFIOmj7A=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    gdb
> +    git

```
commit_hash:
	git rev-parse --short HEAD > COMMIT || echo unknown > COMMIT
```

i just removed the git dependency
