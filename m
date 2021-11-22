From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Mon, 22 Nov 2021 22:06:06 +0000
Message-ID: <147036.rc754670038@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.ea39bd5ffbcc@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.ea39bd5ffbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r754670038
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uri-template/default.nix b/pkgs/development/python-modules/uri-template/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  pythonImportsCheck = [ "${pname}" ];
> +
> +  meta = with lib; {
> +    description = "An implementation of RFC 6570 URI Templates";
> +    homepage = "https://github.com/${owner}/${pname}";
> +    license = licenses.mit;
> +    maintainers = maintainers.kvark;

should be a list
