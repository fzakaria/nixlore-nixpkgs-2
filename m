From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tdfgo: init at git commit 9f0b3325eed3
Date: Sun, 28 Aug 2022 21:55:01 +0000
Message-ID: <188351.rc956786532@nixpkgs.nixlore.dev>
In-Reply-To: <188351.patch.3ac596354ea8@nixpkgs.nixlore.dev>
References: <188351@nixpkgs.nixlore.dev> <188351.patch.3ac596354ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188351#discussion_r956786532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tdfgo/default.nix b/pkgs/tools/misc/tdfgo/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "v0.0.0-9f0b3315eed32409639a05aca55d7a0252681193";
> +  src = fetchFromGitHub {
> +    owner = "digitallyserviced";
> +    repo = "tdfgo";
> +    rev = "9f0b3315eed32409639a05aca55d7a0252681193";
> +    sha256 = "sha256-Lr4+bXdVxYbCXKVzE+fjeLD559HuABK6lOLJ0sBBGNY=";
> +  };
> +  vendorSha256 = "sha256-T6PSs5NfXSXvzlq67rIDbzURyA+25df3nMMfufo0fow=";

```suggestion
  version = "unstable-2022-08-25";

  src = fetchFromGitHub {
    owner = "digitallyserviced";
    repo = "tdfgo";
    rev = "9f0b3315eed32409639a05aca55d7a0252681193";
    sha256 = "sha256-Lr4+bXdVxYbCXKVzE+fjeLD559HuABK6lOLJ0sBBGNY=";
  };

  vendorSha256 = "sha256-T6PSs5NfXSXvzlq67rIDbzURyA+25df3nMMfufo0fow=";
```
