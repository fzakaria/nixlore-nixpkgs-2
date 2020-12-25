From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Fri, 25 Dec 2020 23:25:20 +0000
Message-ID: <107028.rc548921522@nixpkgs.nixlore.dev>
In-Reply-To: <107028.patch.a0a4feb0de05@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.patch.a0a4feb0de05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r548921522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/checkov \
> +      --set PYTHONPATH $PYTHONPATH
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/bridgecrewio/checkov";
> +    description = "Checkov is a static code analysis tool for infrastructure-as-code.";

```suggestion
    description = "Static code analysis tool for infrastructure-as-code";
```
