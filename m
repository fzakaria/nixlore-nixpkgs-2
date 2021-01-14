From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Thu, 14 Jan 2021 07:00:03 +0000
Message-ID: <108041.rc557079119@nixpkgs.nixlore.dev>
In-Reply-To: <108041.patch.fb7b08de3220@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.patch.fb7b08de3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r557079119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/5.x.nix b/pkgs/development/python-modules/sip/5.x.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  propagatedBuildInputs = [ packaging toml ];
> +
> +  src = fetchPypi {
> +    pname = "sip";
> +    inherit version;
> +    sha256 = "1idaivamp1jvbbai9yzv471c62xbqxhaawccvskaizihkd0lq0jx";
> +  };

```suggestion
  src = fetchPypi {
    pname = "sip";
    inherit version;
    sha256 = "1idaivamp1jvbbai9yzv471c62xbqxhaawccvskaizihkd0lq0jx";
  };

  propagatedBuildInputs = [ packaging toml ];
```
