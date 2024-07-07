From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] giftless: init at 0.5.0
Date: Sun, 07 Jul 2024 09:06:37 +0000
Message-ID: <154351.rc1667644339@nixpkgs.nixlore.dev>
In-Reply-To: <154351.patch.b2cdef8bb86a@nixpkgs.nixlore.dev>
References: <154351@nixpkgs.nixlore.dev> <154351.patch.b2cdef8bb86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154351#discussion_r1667644339
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-classful/default.nix b/pkgs/development/python-modules/flask-classful/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://flask-classful.teracy.org/";
> +    description = "Class based views for Flask";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ ];

Would you accept to be a maintainer too ?
