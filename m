From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ete3: init at 3.1.2
Date: Mon, 24 Jan 2022 20:26:53 +0000
Message-ID: <150972.rc791124781@nixpkgs.nixlore.dev>
In-Reply-To: <150972.patch.1d1dc0303895@nixpkgs.nixlore.dev>
References: <150972@nixpkgs.nixlore.dev> <150972.patch.1d1dc0303895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150972#discussion_r791124781
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ete3/default.nix b/pkgs/development/python-modules/ete3/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = [ six numpy ]
> +                          ++ lib.optional withTreeVisualization (if isPy3k then pyqt5 else pyqt4)
> +                          ++ lib.optional withXmlSupport lxml;
> +
> +  meta = with lib; {
> +    description = "A Python framework for the analysis and visualization of trees";
> +    homepage = "http://etetoolkit.org/";
> +    license = licenses.gpl3;

`gpl3Only` or `gpl3Plus`?
