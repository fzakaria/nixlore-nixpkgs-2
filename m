From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgrok: init at 1.3.3
Date: Tue, 25 Jul 2023 11:08:45 +0000
Message-ID: <244974.rc1273373489@nixpkgs.nixlore.dev>
In-Reply-To: <244974.patch.d20b923e93fa@nixpkgs.nixlore.dev>
References: <244974@nixpkgs.nixlore.dev> <244974.patch.d20b923e93fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244974#discussion_r1273373489
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pgrok/default.nix b/pkgs/tools/networking/pgrok/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    moveToOutput bin/pgrokd $server
> +  '';
> +
> +  vendorHash = "sha256-laSfyHFkJJkv4EPMIVcai7RXaGIpUp+0tOpt5vhcLkA=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
