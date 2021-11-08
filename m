From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc-scripts: 2021-03-21 -> 2021-09-24
Date: Mon, 08 Nov 2021 14:01:32 +0000
Message-ID: <144002.rc744751177@nixpkgs.nixlore.dev>
In-Reply-To: <144002.patch.8c0bacae4f34@nixpkgs.nixlore.dev>
References: <144002@nixpkgs.nixlore.dev> <144002.patch.8c0bacae4f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144002#discussion_r744751177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc-scripts/default.nix b/pkgs/tools/networking/vpnc-scripts/default.nix
> @@ -5,11 +5,11 @@
> [...]
> +  version = "unstable-2021-09-24";
>    src = fetchgit {
> -    url = "git://git.infradead.org/users/dwmw2/vpnc-scripts.git";
> -    rev = "8fff06090ed193c4a7285e9a10b42e6679e8ecf3";
> -    sha256 = "14bzzpwz7kdmlbx825h6s4jjdml9q6ziyrq8311lp8caql68qdq1";
> +    url = "https://gitlab.com/openconnect/vpnc-scripts.git";
> +    rev = "b749c2cadc2f32e2efffa69302861f9a7d4a4e5f";
> +    sha256 = "sha256:19aj6mfkclbkx6ycyd4xm7id1bq78ismw0y6z23f6s016k3sjc8c";

```suggestion
    sha256 = "19aj6mfkclbkx6ycyd4xm7id1bq78ismw0y6z23f6s016k3sjc8c";
```
