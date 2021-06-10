From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbofihe: Init at 0.43
Date: Thu, 10 Jun 2021 15:49:51 +0000
Message-ID: <126446.rc649310631@nixpkgs.nixlore.dev>
In-Reply-To: <126446.patch.462730dd7f39@nixpkgs.nixlore.dev>
References: <126446@nixpkgs.nixlore.dev> <126446.patch.462730dd7f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126446#discussion_r649310631
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/jbofihe/default.nix b/pkgs/tools/text/jbofihe/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  checkPhase = ''
> +    (cd tests && ./run *.in)
> +  '';
> +
> +  meta = with lib; {
> +    description = "Parser & analyser for Lojban";
> +    homepage = "https://github.com/lojban/jbofihe";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```
