From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] smb3-foundry: init at 1.2
Date: Mon, 17 Jul 2023 20:53:42 +0000
Message-ID: <244023.rc1265892873@nixpkgs.nixlore.dev>
In-Reply-To: <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
References: <244023@nixpkgs.nixlore.dev> <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244023#discussion_r1265892873
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smb3-foundry/default.nix b/pkgs/applications/misc/smb3-foundry/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    makeWrapper ${pythonEnv}/bin/python $out/bin/smb3-foundry \
> +          --add-flags "$out/app/smb3-foundry.py"
> +    makeWrapper ${pythonEnv}/bin/python $out/bin/smb3-scribe \
> +          --add-flags "$out/app/smb3-scribe.py"
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
