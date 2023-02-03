From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s0ix-selftest-tool: init at 2022-11-04
Date: Fri, 03 Feb 2023 05:18:56 +0000
Message-ID: <214238.rc1095364570@nixpkgs.nixlore.dev>
In-Reply-To: <214238.patch.83838cf7b75a@nixpkgs.nixlore.dev>
References: <214238@nixpkgs.nixlore.dev> <214238.patch.83838cf7b75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214238#discussion_r1095364570
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/s0ix-selftest-tool/default.nix b/pkgs/tools/system/s0ix-selftest-tool/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +        "cannot:${linuxPackages.turbostat}/bin/turbostat"
> +      ];
> +    };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/intel/S0ixSelftestTool";
> +    description = "A tool for testing the S2idle path CPU Package C-state and S0ix failures in Linux OS for Intel® Client platforms, it also supports the basic runtime PC10 status check. ";

A bit too wordy, also no trailing dot.
