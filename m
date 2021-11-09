From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2.7-filelock: Init version 3.2.1 for Python 2
Date: Tue, 09 Nov 2021 13:40:40 +0000
Message-ID: <145121.rc745625172@nixpkgs.nixlore.dev>
In-Reply-To: <145121.patch.b982294b6f5a@nixpkgs.nixlore.dev>
References: <145121@nixpkgs.nixlore.dev> <145121.patch.b982294b6f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145121#discussion_r745625172
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filelock/3.2.nix b/pkgs/development/python-modules/filelock/3.2.nix
> @@ -0,0 +1,18 @@
> [...]
> +    sha256 = "1qry67zv2pmz8px6wdfbjqv75nmryy2ac7asqgs6q6db2722kpcw";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/benediktschmitt/py-filelock";
> +    description = "A platform independent file lock for Python";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ henkkalkwater ];

You need to add yourself on `maintainers-list.nix` file.
