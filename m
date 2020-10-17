From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Sat, 17 Oct 2020 07:22:02 +0000
Message-ID: <100660.rc506849101@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506849101
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,298 @@
> [...]
> +    dontFixup = true;
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +    outputHash = "0000000000000000000000000000000000000000000000000000";
> +  }
> +```
> +
> +The build will fail, and tell you the expected hash to place. After which once you have, the build will return with a _/nix/store_ entry whose contents are the full Maven repository.

```suggestion
The build will fail, and tell you the expected `outputHash` to place. When you've set the hash, the build will return with a _/nix/store_ entry whose contents are the full Maven repository.
```
