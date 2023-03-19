From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycddl: init at 0.4.0
Date: Sun, 19 Mar 2023 22:11:11 +0000
Message-ID: <221220.rc1141480725@nixpkgs.nixlore.dev>
In-Reply-To: <221220.rc1141332371@nixpkgs.nixlore.dev>
References: <221220@nixpkgs.nixlore.dev> <221220.rc1141332371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221220#discussion_r1141480725
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycddl/default.nix b/pkgs/development/python-modules/pycddl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook psutil cbor2 pytest-benchmark ];
> +  pythonImportsCheck = [ "pycddl" ];
> +  pytestFlagsArray = [ "--benchmark-disable" ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for the very useful Rust cddl crate";

The text I added is copied verbatim from the project's own self-description.  Is it nixpkgs job to come up with its own description for each project?
