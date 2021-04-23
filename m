From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Fri, 23 Apr 2021 22:38:30 +0000
Message-ID: <120453.rc619528027@nixpkgs.nixlore.dev>
In-Reply-To: <120453.patch.5b8248891fa8@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev> <120453.patch.5b8248891fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#discussion_r619528027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humblewx/default.nix b/pkgs/development/python-modules/humblewx/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "thetimelineproj";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0fv8gwlbcj000qq34inbwgxf0xgibs590dsyqnw0mmyb7f1iq210";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ wxPython_4_0 ];

```suggestion
  propagatedBuildInputs = [ wxPython_4_0 ];
```
