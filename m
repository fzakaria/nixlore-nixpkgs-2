From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:29:47 +0000
Message-ID: <177530.rc913690812@nixpkgs.nixlore.dev>
In-Reply-To: <177530.r1028449488@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.r1028449488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913690812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt-builder/6.x.nix b/pkgs/development/python-modules/pyqt-builder/6.x.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # There aren't tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "PEP 517 compliant build system for PyQt";
> +    homepage = "https://pypi.org/project/PyQt-builder/";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ];

new packages must have maintainers set.
