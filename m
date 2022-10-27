From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.testbook: init at 0.4.2
Date: Thu, 27 Oct 2022 20:00:58 +0000
Message-ID: <197551.rc1007318028@nixpkgs.nixlore.dev>
In-Reply-To: <197551.rc1007296695@nixpkgs.nixlore.dev>
References: <197551@nixpkgs.nixlore.dev> <197551.rc1007296695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197551#discussion_r1007318028
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testbook/default.nix b/pkgs/development/python-modules/testbook/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  checkPhase = "pytest";
> +
> +  meta = with lib; {
> +    description = "A unit testing framework extension for testing code in Jupyter Notebooks";
> +    homepage = "https://testbook.readthedocs.io/";
> +    license = with licenses; [bsd3];
> +    maintainers = with maintainers; [djacu];

Resolved in latest commit
