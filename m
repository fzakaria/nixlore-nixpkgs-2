From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: unbreak
Date: Tue, 29 Dec 2020 14:39:20 +0000
Message-ID: <107864.rc549728282@nixpkgs.nixlore.dev>
In-Reply-To: <107864.patch.8b031aab25b3@nixpkgs.nixlore.dev>
References: <107864@nixpkgs.nixlore.dev> <107864.patch.8b031aab25b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107864#discussion_r549728282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -1,14 +1,25 @@
> [...]
> +  pname = "pydicom-data";
> +  src = fetchFromGitHub {
> +    owner = "pydicom";
> +    repo = pname;
> +    rev = "bbb723879690bb77e077a6d57657930998e92bd5";
> +    sha256 = "0fdb3rqjd1s2hjylf1vrlzhhkxnb9837s5cnb2idb95gx6ska8kl";
> +  };
> +  buildInputs = [ pytest ];

```suggestion
  pname = "pydicom-data";

  src = fetchFromGitHub {
    owner = "pydicom";
    repo = pname;
    rev = "bbb723879690bb77e077a6d57657930998e92bd5";
    sha256 = "0fdb3rqjd1s2hjylf1vrlzhhkxnb9837s5cnb2idb95gx6ska8kl";
  };

  buildInputs = [ pytest ];
```
