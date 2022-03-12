From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Sat, 12 Mar 2022 20:58:13 +0000
Message-ID: <163226.rc825349802@nixpkgs.nixlore.dev>
In-Reply-To: <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev> <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#discussion_r825349802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/persistent-evdev/default.nix b/pkgs/servers/persistent-evdev/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "GolUNWI0XDdaFCrCd0Wcb7ulwKtg6FYGyd4G1C035mQ=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    evdev pyudev
> +  ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
