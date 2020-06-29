From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.i3ipc: 2.1.1 -> 2.2.1
Date: Mon, 29 Jun 2020 15:28:46 +0000
Message-ID: <91757.rc447058765@nixpkgs.nixlore.dev>
In-Reply-To: <91757.patch.2eb7a440d8c8@nixpkgs.nixlore.dev>
References: <91757@nixpkgs.nixlore.dev> <91757.patch.2eb7a440d8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91757#discussion_r447058765
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -6,13 +6,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner  = "acrisci";
>      repo   = "i3ipc-python";
>      rev    = "v${version}";
> -    sha256 = "10zpbiw1gcndn439g1vxcdkxllwp02qcmaal4w7hi2rzgaw1xkdk";
> +    sha256 = "13bzs9dcv27czpnnbgz7a037lm8h991c8gk0qzzk5mq5yak24715";
>    };
>    propagatedBuildInputs = [ enum-compat xlib ];

please remove `enum-compat` since it's no longer required
```suggestion
  propagatedBuildInputs = [ xlib ];
```
