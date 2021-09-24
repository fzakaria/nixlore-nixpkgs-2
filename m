From: "anirrudh" <anirrudh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-osc: init at 1.7.7
Date: Fri, 24 Sep 2021 15:06:18 +0000
Message-ID: <139252.rc715692532@nixpkgs.nixlore.dev>
In-Reply-To: <139252.rc715245463@nixpkgs.nixlore.dev>
References: <139252@nixpkgs.nixlore.dev> <139252.rc715245463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139252#discussion_r715692532
X-GitHub-Login: anirrudh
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

Ah, I did, my bad. Shall commit now!
