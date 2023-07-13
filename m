From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: init at 3.0
Date: Thu, 13 Jul 2023 20:01:36 +0000
Message-ID: <237952.rc1263002558@nixpkgs.nixlore.dev>
In-Reply-To: <237952.patch.a6b6203b6d2c@nixpkgs.nixlore.dev>
References: <237952@nixpkgs.nixlore.dev> <237952.patch.a6b6203b6d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237952#discussion_r1263002558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/sv-lang/default.nix b/pkgs/applications/science/electronics/sv-lang/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "sv-lang";
> +  version = "3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "MikePopoloski";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-v2sStvukLFMRXGeATxvizmnwEPDE4kwnS06n+37OrJA=";

```
building '/nix/store/d8riws552a8swismca9xanipd1xd9hxn-source.drv'...
building '/nix/store/c26cpidg8828r3xfcaixkdynz3hci19i-source.drv'...
trying https://github.com/martinus/unordered_dense/archive/v2.0.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
trying https://github.com/MikePopoloski/sv-lang/archive/v3.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     9    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for '/nix/store/d8riws552a8swismca9xanipd1xd9hxn-source.drv' failed with exit code 1;
```
