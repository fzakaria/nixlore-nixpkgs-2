From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sgrep: init at 1.94a
Date: Mon, 11 Jul 2022 05:39:02 +0000
Message-ID: <180874.rc917557363@nixpkgs.nixlore.dev>
In-Reply-To: <180874.patch.37681056c20e@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev> <180874.patch.37681056c20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874#discussion_r917557363
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgrep/default.nix b/pkgs/tools/text/sgrep/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      ${sgrep}/bin/sgrep "$expr" <<<$data >$out
> +      read result <$out
> +      [[ $result = 1 ]]
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "https://www.cs.helsinki.fi/u/jjaakkol/sgrep.html";
> +      description = "a grep for structured text formats such as XML";

```suggestion
      description = "A grep for structured text formats such as XML";
```
