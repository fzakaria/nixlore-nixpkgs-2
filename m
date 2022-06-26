From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: release-2022-05-31 -> release-2022-06-21
Date: Sun, 26 Jun 2022 11:45:57 +0000
Message-ID: <179162.rc906801476@nixpkgs.nixlore.dev>
In-Reply-To: <179162.patch.efe84746594a@nixpkgs.nixlore.dev>
References: <179162@nixpkgs.nixlore.dev> <179162.patch.efe84746594a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179162#discussion_r906801476
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/boulder/default.nix b/pkgs/tools/admin/boulder/default.nix
> @@ -5,14 +5,14 @@
> [...]
> -  rev = "99dcb9a5b31be576a55e33184581c942421bc172";
> +  version = "release-2022-06-21";
> +  rev = "09f87bb31a57f9a04932b7175fab1e3cabffd86f";
>  
>    src = fetchFromGitHub {
>      owner = "letsencrypt";
>      repo = "boulder";
>      rev = version;

```suggestion
    rev = "release-${version}";
```
