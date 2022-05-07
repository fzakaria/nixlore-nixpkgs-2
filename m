From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 17:47:24 +0000
Message-ID: <171959.rc867377237@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.fc03f7f6cad9@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.fc03f7f6cad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867377237
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -75,6 +77,10 @@ buildPythonPackage rec {
>      # enabled in nixpkgs.
>      # Upstream Issue: https://issues.apache.org/jira/browse/ARROW-11393
>      "--deselect=pyarrow/tests/test_memory.py::test_env_var"
> +    "--deselect=pyarrow/tests/test_fs.py::test_resolve_s3_region"
> +    "--deselect=pyarrow/tests/test_fs.py::test_s3_real_aws"
> +    "--deselect=pyarrow/tests/test_fs.py::test_s3_real_aws_region_selection"
> +    "--deselect=pyarrow/tests/test_fs.py::test_s3_options"

why do these need to be disabled?
