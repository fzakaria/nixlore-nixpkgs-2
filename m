From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:27:26 +0000
Message-ID: <177530.rc913688986@nixpkgs.nixlore.dev>
In-Reply-To: <177530.r1028449488@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.r1028449488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913688986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,114 @@
> [...]
> +  # help sip to import /build/PyQt6-6.3.0/project.py
> +  # to enable parallel configure + codegen
> +  enableParallelBuilding = true;
> +  configurePhase = ''
> +    export PYTHONPATH="$PWD:$PYTHONPATH"
> +  '';
> +
> +  # Checked using pythonImportsCheck

```suggestion
```
pythonImportsCheck should be added regardless if proper tests are run. The comment should mention why we can't run tests or if there are none or similar.
