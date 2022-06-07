From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rwc: init at 0.2
Date: Tue, 07 Jun 2022 00:36:45 +0000
Message-ID: <176624.rc890668832@nixpkgs.nixlore.dev>
In-Reply-To: <176624.patch.f9b9e8b16f26@nixpkgs.nixlore.dev>
References: <176624@nixpkgs.nixlore.dev> <176624.patch.f9b9e8b16f26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176624#discussion_r890668832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rwc/default.nix b/pkgs/tools/system/rwc/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "rwc";
> +  version = "0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "leahneukirchen";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
