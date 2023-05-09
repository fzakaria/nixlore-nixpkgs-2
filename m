From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] powerdns-admin: 0.3.0 -> 0.4.1
Date: Tue, 09 May 2023 13:03:01 +0000
Message-ID: <227642.rc1188565545@nixpkgs.nixlore.dev>
In-Reply-To: <227642.patch.fbe371c01960@nixpkgs.nixlore.dev>
References: <227642@nixpkgs.nixlore.dev> <227642.patch.fbe371c01960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227642#discussion_r1188565545
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-session-captcha/default.nix b/pkgs/development/python-modules/flask-session-captcha/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-JMfTSwDT1TeCIecn8vUAr4lylsBxksBrlYB7X/OpD14=";
> +  };
> +
> +  propagatedBuildInputs = [ flask flask-sessionstore captcha ];
> +
> +  doCheck = false;

https://github.com/Tethik/flask-session-captcha/blob/master/setup.py#L21

That looks fairly easy to achieve.
