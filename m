From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-osc: init at 1.7.7
Date: Fri, 24 Sep 2021 14:53:55 +0000
Message-ID: <139252.rc715682825@nixpkgs.nixlore.dev>
In-Reply-To: <139252.rc715245463@nixpkgs.nixlore.dev>
References: <139252@nixpkgs.nixlore.dev> <139252.rc715245463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139252#discussion_r715682825
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-osc/default.nix b/pkgs/development/python-modules/python-osc/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  pythonImportsCheck = [ "pythonosc" ];
> +
> +  meta = with lib; {
> +    description = "Open Sound Control server and client in pure python";
> +    homepage = "https://github.com/attwad/python-osc";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ "anirrudh" ];

I think you forgot to change it
