From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Sun, 29 Nov 2020 00:34:57 +0000
Message-ID: <89493.rc532123856@nixpkgs.nixlore.dev>
In-Reply-To: <89493.patch.0bdbba1beedb@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.patch.0bdbba1beedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r532123856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +  meta = {
> +    homepage = "https://github.com/vishnubob/wait-for-it";
> +    description =
> +      "Pure bash script to test and wait on the availability of a TCP host and port";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.silviogutierrez ];
> +  };

```suggestion
  meta = with lib; {
    homepage = "https://github.com/vishnubob/wait-for-it";
    description = "Pure bash script to test and wait on the availability of a TCP host and port";
    license = licenses.mit;
    maintainers = with maintainers; [ silviogutierrez ];
  };
```
