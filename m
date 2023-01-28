From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 28 Jan 2023 12:37:33 +0000
Message-ID: <209192.rc1089726839@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1089726839
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +  version = "282.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "cockpit-project";
> +    repo = "cockpit";
> +    rev = "83d2ca1295a47c4d2c5a2904a27f8087d2641657";
> +    sha256 = "sha256-8iKLZWKplOvImHHlZKfQgyqSHGnF/jYuNbOsRycoiTM=";
> +    # leaveDotGit = true;

```suggestion
```
