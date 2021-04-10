From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyperpotamus: init at 0.38.2
Date: Sat, 10 Apr 2021 14:42:28 +0000
Message-ID: <118992.rc611053101@nixpkgs.nixlore.dev>
In-Reply-To: <118992.patch.b79b14ac0492@nixpkgs.nixlore.dev>
References: <118992@nixpkgs.nixlore.dev> <118992.patch.b79b14ac0492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118992#discussion_r611053101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hyperpotamus/default.nix b/pkgs/tools/networking/hyperpotamus/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +(import ./hyperpotamus.nix {
> +  inherit pkgs;
> +  inherit (stdenv.hostPlatform) system;
> +})."hyperpotamus-${version}".override {
> +  meta = {
> +    description = "YAML/JSON automation scripting";
> +    homepage = "https://github.com/pmarkert/hyperpotamus";
> +    license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
