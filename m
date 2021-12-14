From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanosaur: init at unstable-2021-12-03
Date: Tue, 14 Dec 2021 19:50:59 +0000
Message-ID: <150746.rc768994333@nixpkgs.nixlore.dev>
In-Reply-To: <150746.patch.98f026b5d12c@nixpkgs.nixlore.dev>
References: <150746@nixpkgs.nixlore.dev> <150746.patch.98f026b5d12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150746#discussion_r768994333
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nanosaur/default.nix b/pkgs/games/nanosaur/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  rev = "cbe903e7f8839794fbe572ea4c811e2c802a4038";
> +  src = fetchgit {
> +    url = "https://github.com/jorio/Nanosaur.git";
> +    rev = "b567a3e6d7fd1cbc43800cfaa1bd82f31c6d9fae";
> +    sha256 = "190qpwys1gi0vnis34hl06b1f3y8b3gmrkf5pfya6mql5jwkmyiz";
> +    fetchSubmodules = true;
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "jorio";
    repo = pname;
    rev = "b567a3e6d7fd1cbc43800cfaa1bd82f31c6d9fae";
    sha256 = "sha256-P/o6uSwUV6O8u8XNXN9YyA8XlgEUkqGj3SC+oD2/GKQ=";
    fetchSubmodules = true;
  };
```
