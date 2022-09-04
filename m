From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ferretdb: init at 0.5.2
Date: Sun, 04 Sep 2022 12:50:38 +0000
Message-ID: <188584.rc962308919@nixpkgs.nixlore.dev>
In-Reply-To: <188584.patch.d6f0c7e0bc66@nixpkgs.nixlore.dev>
References: <188584@nixpkgs.nixlore.dev> <188584.patch.d6f0c7e0bc66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188584#discussion_r962308919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "FerretDB";
> +  version = "0.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "FerretDB";
> +    repo = pname;

```suggestion
}:

buildGoModule rec {
  pname = "ferretdb";
  version = "0.5.2";

  src = fetchFromGitHub {
    owner = "FerretDB";
    repo = "FerretDB";
```
