From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectre-cli: init at unstable-2022-02-05
Date: Fri, 27 May 2022 08:33:21 +0000
Message-ID: <174811.rc883395544@nixpkgs.nixlore.dev>
In-Reply-To: <174811.patch.74e4125f1805@nixpkgs.nixlore.dev>
References: <174811@nixpkgs.nixlore.dev> <174811.patch.74e4125f1805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174811#discussion_r883395544
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/spectre-cli/default.nix b/pkgs/tools/security/spectre-cli/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mv spectre $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "A stateless cryptographic identity algorithm";
> +    homepage = "https://spectre.app";
> +    license = licenses.gpl3;
> +    maintainers = [ lib.maintainers.emmabastas ];

```suggestion
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ emmabastas ];
```
