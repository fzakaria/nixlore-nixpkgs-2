From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livedl: init at unstable-2021-05-16
Date: Sun, 20 Jun 2021 14:00:32 +0000
Message-ID: <127562.rc654940271@nixpkgs.nixlore.dev>
In-Reply-To: <127562.patch.4396ba534bf3@nixpkgs.nixlore.dev>
References: <127562@nixpkgs.nixlore.dev> <127562.patch.4396ba534bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127562#discussion_r654940271
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/livedl/default.nix b/pkgs/tools/misc/livedl/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule rec {
> +
> +  pname = "livedl";
> +  version = "a8720f1";
> +
> +  src = fetchFromGitHub {
> +    owner = "himananiito";
> +    repo = "livedl";

```suggestion
    repo = pname;
```
