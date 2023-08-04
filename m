From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Fri, 04 Aug 2023 07:12:12 +0000
Message-ID: <245670.rc1284066625@nixpkgs.nixlore.dev>
In-Reply-To: <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1284066625
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  '';
> +
> +  preCheck = ''
> +    # Allow the tests to run `nbqa` itself from the path
> +    export PATH="$out/bin":"$PATH"
> +  '';
> +
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
