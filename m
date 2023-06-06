From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pigz: 2.6 -> 2.7
Date: Tue, 06 Jun 2023 08:27:30 +0000
Message-ID: <223504.rc1219168919@nixpkgs.nixlore.dev>
In-Reply-To: <223504.patch.fc1d09c5549f@nixpkgs.nixlore.dev>
References: <223504@nixpkgs.nixlore.dev> <223504.patch.fc1d09c5549f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223504#discussion_r1219168919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/pigz/default.nix b/pkgs/tools/compression/pigz/default.nix
> @@ -1,16 +1,24 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "pigz";
> -  version = "2.6";
> +  version = "2.7";
>  
>    src = fetchFromGitHub {
>        owner = "madler";
>        repo = "${pname}";

```suggestion
      repo = pname;
```
