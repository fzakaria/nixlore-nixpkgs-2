From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Thu, 18 May 2023 21:17:24 +0000
Message-ID: <231548.rc1198315261@nixpkgs.nixlore.dev>
In-Reply-To: <231548.patch.56766e3f1f65@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.patch.56766e3f1f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1198315261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvisa-sim/default.nix b/pkgs/development/python-modules/pyvisa-sim/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "pyvisa_sim/testsuite/test_all.py"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simulated backend for PyVISA implementing TCPIP, GPIB, RS232, and USB resources";
> +    homepage = "https://pyvisa.readthedocs.io/projects/pyvisa-sim/en/latest/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

same here
