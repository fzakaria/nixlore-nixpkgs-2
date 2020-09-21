From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mohawk: init at 1.1.0
Date: Mon, 21 Sep 2020 01:45:39 +0000
Message-ID: <98336.rc491763054@nixpkgs.nixlore.dev>
In-Reply-To: <98336.rc491746834@nixpkgs.nixlore.dev>
References: <98336@nixpkgs.nixlore.dev> <98336.rc491746834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98336#discussion_r491763054
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mohawk/default.nix b/pkgs/development/python-modules/mohawk/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    pytest mohawk/tests.py
> +  '';
> +
> +  meta = {
> +    description = "Python library for Hawk HTTP authorization.";
> +    homepage = "https://github.com/kumar303/mohawk";
> +    license = licenses.mpl20;
> +    maintainers = [ ];

Cool, I will skip for now. Any suggestions on the equivalent of `python3 -c "import mohawk"` but using mohawk from `result`? Best I've come up with is `PYTHONPATH=result/lib/python3.8/site-packages:/nix/store/md9ld5w5s4dkqkm0rjbsqrlzlhyjiq4y-python3.8-six-1.15.0/lib/python3.8/site-packages python -c "import mohawk"`.
