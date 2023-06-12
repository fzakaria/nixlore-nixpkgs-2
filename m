From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semantic-release: init at 21.0.5
Date: Mon, 12 Jun 2023 01:33:32 +0000
Message-ID: <236683.rc1225994401@nixpkgs.nixlore.dev>
In-Reply-To: <236683.patch.0a4512bdaa7d@nixpkgs.nixlore.dev>
References: <236683@nixpkgs.nixlore.dev> <236683.patch.0a4512bdaa7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236683#discussion_r1225994401
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/semantic-release/default.nix b/pkgs/development/tools/semantic-release/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fully automated version management and package publishing";
> +    homepage = "https://semantic-release.gitbook.io/semantic-release/";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.sestrella ];
> +  };

```suggestion
  meta = {
    description = "Fully automated version management and package publishing";
    homepage = "https://semantic-release.gitbook.io/semantic-release/";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.sestrella ];
  };
```
