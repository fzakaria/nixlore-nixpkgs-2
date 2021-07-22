From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nengo-gui: init at 0.4.8
Date: Thu, 22 Jul 2021 14:13:16 +0000
Message-ID: <130015.rc674834622@nixpkgs.nixlore.dev>
In-Reply-To: <130015.patch.e0448c3667b2@nixpkgs.nixlore.dev>
References: <130015@nixpkgs.nixlore.dev> <130015.patch.e0448c3667b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130015#discussion_r674834622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/nengo-gui/default.nix b/pkgs/applications/science/machine-learning/nengo-gui/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nengo";
> +    repo = "nengo-gui";
> +    rev = "v${version}";
> +    sha256 = "1awb0h2l6yifb77zah7a4qzxqvkk4ac5fynangalidr10sk9rzk3";
> +  };
> +
> +  propagatedBuildInputs = [ nengo ];

```suggestion
  propagatedBuildInputs = with python3Packages; [ nengo ];
```
