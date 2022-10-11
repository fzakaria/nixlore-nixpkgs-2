From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains{,-ng}: swap priority 4 and 5 in get_config_path
Date: Tue, 11 Oct 2022 14:05:40 +0000
Message-ID: <195368.rc992374930@nixpkgs.nixlore.dev>
In-Reply-To: <195368.patch.9bd52cf47cf3@nixpkgs.nixlore.dev>
References: <195368@nixpkgs.nixlore.dev> <195368.patch.9bd52cf47cf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195368#discussion_r992374930
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/rofl0r/proxychains-ng/commit/9b42da71f4df7b783cf07a58ffa095e293c43380.patch";
>        sha256 = "sha256-tYv9XP51WtsjaoklwQk3D/MQceoOvtdMwBraECt6AXQ=";
>      })
> +    ./swap-priority-4-and-5-in-get_config_path.patch

```suggestion
    # https://github.com/NixOS/nixpkgs/issues/136093
    ./swap-priority-4-and-5-in-get_config_path.patch
```
