From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.requests-hawk: init at 1.0.1
Date: Sat, 26 Sep 2020 19:25:08 +0000
Message-ID: <98881.rc495487390@nixpkgs.nixlore.dev>
In-Reply-To: <98881.rc495487027@nixpkgs.nixlore.dev>
References: <98881@nixpkgs.nixlore.dev> <98881.rc495487027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98881#discussion_r495487390
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-hawk/default.nix b/pkgs/development/python-modules/requests-hawk/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  propagatedBuildInputs = [ mohawk requests ];
> +
> +  meta = {
> +    description = "Hawk authentication strategy for the requests python library.";
> +    homepage = "https://github.com/sam-washington/requests-hawk";
> +    license = licenses.asl20;
> +    maintainers = [ ];

Same conversation as last week :smile: : https://github.com/NixOS/nixpkgs/pull/98336#discussion_r491759482.
