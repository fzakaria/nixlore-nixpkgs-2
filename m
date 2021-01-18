From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Mon, 18 Jan 2021 11:28:22 +0000
Message-ID: <106696.rc559499640@nixpkgs.nixlore.dev>
In-Reply-To: <106696.patch.9d14837076c3@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev> <106696.patch.9d14837076c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#discussion_r559499640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  checkInputs = [ pytestCheckHook nose ];
> +
> +  meta = with lib; {
> +    description = "API and command line interface for HDFS";
> +    homepage = "https://hdfscli.readthedocs.io/en/latest/";
> +    changelog = "https://github.com/mtth/hdfs/blob/master/CHANGES";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

same as above.
