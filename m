From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiln: init at 0.2.1
Date: Tue, 01 Jun 2021 18:18:46 +0000
Message-ID: <125268.rc643378896@nixpkgs.nixlore.dev>
In-Reply-To: <125268.patch.40888fda3189@nixpkgs.nixlore.dev>
References: <125268@nixpkgs.nixlore.dev> <125268.patch.40888fda3189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125268#discussion_r643378896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiln/default.nix b/pkgs/applications/misc/kiln/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple static site generator for Gemini";
> +    homepage = "https://git.sr.ht/~adnano/kiln";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ sikmir ];
> +    platforms = platforms.unix;

```suggestion
```
