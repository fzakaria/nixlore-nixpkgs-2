From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Pslab python lib
Date: Thu, 08 Jul 2021 00:39:13 +0000
Message-ID: <129578.rc665791565@nixpkgs.nixlore.dev>
In-Reply-To: <129578.patch.3c80b8044f0c@nixpkgs.nixlore.dev>
References: <129578@nixpkgs.nixlore.dev> <129578.patch.3c80b8044f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129578#discussion_r665791565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pslab/default.nix b/pkgs/development/python-modules/pslab/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ numpy pyserial scipy ];
> +
> +  pythonImportsCheck = [ "pslab" ];
> +
> +  meta = with lib; {
> +    description = "The Python library for the Pocket Science Lab from FOSSASIA";
> +    homepage = "https://github.com/fossasia/pslab-python";
> +    license = licenses.gpl3;

Do you know if the license is gpl3Only or gpl3Plus?
