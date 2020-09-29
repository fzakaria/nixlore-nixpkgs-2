From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-remote-codecommit: init at 1.15.1
Date: Tue, 29 Sep 2020 12:08:21 +0000
Message-ID: <98847.rc496663413@nixpkgs.nixlore.dev>
In-Reply-To: <98847.rc495487686@nixpkgs.nixlore.dev>
References: <98847@nixpkgs.nixlore.dev> <98847.rc495487686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98847#discussion_r496663413
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-remote-codecommit/default.nix b/pkgs/development/python-modules/git-remote-codecommit/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "052j1a4a9gccyq6wrzih81jgxx9ayqqdh42iy72zibgrji5d96fd";
> +  };
> +
> +  propagatedBuildInputs = [ botocore ];

The source contains 23 tests. Switching to the GitHub repo fixed it.
