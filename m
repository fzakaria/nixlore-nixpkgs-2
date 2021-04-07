From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitoring-plugins: 2.2.0 -> 2.3.0
Date: Wed, 07 Apr 2021 08:18:17 +0000
Message-ID: <118716.rc608440280@nixpkgs.nixlore.dev>
In-Reply-To: <118716.patch.18646d4cce70@nixpkgs.nixlore.dev>
References: <118716@nixpkgs.nixlore.dev> <118716.patch.18646d4cce70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118716#discussion_r608440280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/default.nix b/pkgs/servers/monitoring/plugins/default.nix
> @@ -1,86 +1,117 @@
> [...]
>    src = fetchFromGitHub {
> -    owner  = "monitoring-plugins";
> -    repo   = "monitoring-plugins";
> -    rev    = "v${majorVersion}";
> -    sha256 = "1pw7i6d2cnb5nxi2lbkwps2qzz04j9zd86fzpv9ka896b4aqrwv1";
> +    owner = "monitoring-plugins";
> +    repo = "monitoring-plugins";
> +    rev = "v" + lib.versions.majorMinor version;

```suggestion
    rev = "v${lib.versions.majorMinor version}";
```
