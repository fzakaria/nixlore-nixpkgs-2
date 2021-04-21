From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Wed, 21 Apr 2021 03:00:37 +0000
Message-ID: <120018.rc617167536@nixpkgs.nixlore.dev>
In-Reply-To: <120018.patch.b7387c5cf461@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev> <120018.patch.b7387c5cf461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#discussion_r617167536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -1,17 +1,17 @@
> [...]
>    src = fetchFromGitHub {
> -    owner  = "TheLocehiliosan";
> -    repo   = "yadm";
> -    rev    = version;
> -    sha256 = "128qlx8mp7h5ifapqqgsj3fwghn3q6x6ya0y33h5r7gnassd3njr";
> +    owner = "TheLocehiliosan";
> +    repo = "yadm";
> +    rev = "a4d39c75045bfca9277284ff0513eb022237a88e";

```suggestion
    rev = version;
```
