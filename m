From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Mon, 02 Nov 2020 17:13:56 +0000
Message-ID: <102306.rc516127308@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r516127308
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc/default.nix.esh b/pkgs/development/python-modules/pyobjc/default.nix.esh
> @@ -0,0 +1,108 @@
> [...]
> +    # AttributeError: MTLIndirectCommandBufferExecutionRangeMake
> +    substituteInPlace PyObjCTest/test_mtlindirectcommandbuffer.py \
> +      --replace 'def test_functions(self):' 'def disabled_test_functions(self):'
> +<% fi -%>
> +  '';
> +<% else -%>
> +  dontUseSetuptoolsCheck = true;
> +  pythonImportcheck = [ "pyobjc-framework-<%= $framework %>" ];

`pythonImportCheck` with Capital C
