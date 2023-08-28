From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netclient: init at 0.21.0
Date: Mon, 28 Aug 2023 07:17:58 +0000
Message-ID: <244197.rc1307007901@nixpkgs.nixlore.dev>
In-Reply-To: <244197@nixpkgs.nixlore.dev>
References: <244197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244197#discussion_r1307007901
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netclient/default.nix b/pkgs/applications/networking/netclient/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "netclient";
> +  version = "0.20.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "gravitl";
> +    repo = pname;

```suggestion
    repo = "netclient";
```
