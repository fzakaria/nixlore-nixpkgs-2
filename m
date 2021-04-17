From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] plover.dev-with-plugins: init
Date: Sat, 17 Apr 2021 14:27:43 +0000
Message-ID: <119702.rc615261547@nixpkgs.nixlore.dev>
In-Reply-To: <119702.patch.b846d83ec2c6@nixpkgs.nixlore.dev>
References: <119702@nixpkgs.nixlore.dev> <119702.patch.b846d83ec2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119702#discussion_r615261547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "f12604869b80c730192a84403f8a9b513c3f2520";
> +    sha256 = "0a2n4gxpv7wlp7wxjppnigbwvc36zjam97xdzk1g8xg43jb6pjhd";
> +  };
> +
> +  propagatedBuildInputs = [ python.pkgs.requests ];
> +
> +  # tests try to access network
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "requests_futures" ];
```
