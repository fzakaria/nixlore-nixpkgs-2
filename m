From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lensfun: update lensfun databases
Date: Mon, 11 Jan 2021 01:41:00 +0000
Message-ID: <108991.rc554656155@nixpkgs.nixlore.dev>
In-Reply-To: <108991.patch.9137be6daa62@nixpkgs.nixlore.dev>
References: <108991@nixpkgs.nixlore.dev> <108991.patch.9137be6daa62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108991#discussion_r554656155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lensfun/default.nix b/pkgs/development/libraries/lensfun/default.nix
> @@ -1,24 +1,43 @@
> [...]
> +    rev = "4672d765a17bfef7bc994ca7008cb717c61045d5";
> +    sha256 = "00x35xhpn55j7f8qzakb6wl1ccbljg1gqjb93jl9w3mha2bzsr41";
> +  };
> +
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;
> +  src = fetchFromGitHub {

```suggestion
  inherit pname version;

  src = fetchFromGitHub {
```
