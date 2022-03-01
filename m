From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rich-rst: init at 1.1.5
Date: Tue, 01 Mar 2022 11:13:00 +0000
Message-ID: <162321.rc816674830@nixpkgs.nixlore.dev>
In-Reply-To: <162321.patch.ebc769337f7d@nixpkgs.nixlore.dev>
References: <162321@nixpkgs.nixlore.dev> <162321.patch.ebc769337f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162321#discussion_r816674830
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich-rst/default.nix b/pkgs/development/python-modules/rich-rst/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wasi-master";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0g1whhw07jgy46a1x85pd23gs356j1cc229wqf5j3x4r11kin6i5";
> +  };
> +
> +  propagatedBuildInputs = [ docutils rich ];

```suggestion
  propagatedBuildInputs = [ docutils rich ];
  
  # Module has no tests
  noCheck = false;
```
