From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.selectors34: drop
Date: Wed, 16 Jun 2021 00:57:46 +0000
Message-ID: <124897.rc652271032@nixpkgs.nixlore.dev>
In-Reply-To: <124897.patch.2d82a3e2cad0@nixpkgs.nixlore.dev>
References: <124897@nixpkgs.nixlore.dev> <124897.patch.2d82a3e2cad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124897#discussion_r652271032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -48,6 +48,7 @@ mapAliases ({
>    pytest-pep8 = pytestpep8; # added 2021-01-04
>    pytestpep8 = throw "pytestpep8 was removed because it is abandoned and no longer compatible with pytest v6.0"; # added 2020-12-10
>    qasm2image = throw "qasm2image is no longer maintained (since November 2018), and is not compatible with the latest pythonPackages.qiskit versions."; # added 2020-12-09
> +  selectors34 = throw "selectors34 has been removed: functionality provided by Python itself; archived by upstream."; # Added 2021-06-10

👍🏼
