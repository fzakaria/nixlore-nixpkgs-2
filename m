From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk-io: init at 1.2.2
Date: Fri, 28 Oct 2022 03:37:53 +0000
Message-ID: <194895.rc1007577008@nixpkgs.nixlore.dev>
In-Reply-To: <194895.patch.5ab95b1b9302@nixpkgs.nixlore.dev>
References: <194895@nixpkgs.nixlore.dev> <194895.patch.5ab95b1b9302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194895#discussion_r1007577008
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trunk-io/default.nix b/pkgs/development/tools/trunk-io/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    homepage = "https://trunk.io/";
> +    description = "Developer experience toolkit used to check, test, merge, and monitor code";
> +    lincense = licenses.unfree;

```suggestion
    license = licenses.unfree;
```
