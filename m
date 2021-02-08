From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-subidy: init at 1.0.0
Date: Mon, 08 Feb 2021 12:35:57 +0000
Message-ID: <104772.rc572012330@nixpkgs.nixlore.dev>
In-Reply-To: <104772.patch.d86726aebf4b@nixpkgs.nixlore.dev>
References: <104772@nixpkgs.nixlore.dev> <104772.patch.d86726aebf4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104772#discussion_r572012330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/subidy.nix b/pkgs/applications/audio/mopidy/subidy.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Prior99";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0c5ghhhrj5v3yp4zmll9ari6r5c6ha8c1izwqshvadn40b02q7xz";
> +  };
> +
> +  propagatedBuildInputs = [ mopidy pythonPackages.py-sonic];

```suggestion
  propagatedBuildInputs = [ mopidy pythonPackages.py-sonic ];
```
