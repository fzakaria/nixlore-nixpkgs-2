From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cobang: init at 0.9.6
Date: Fri, 04 Mar 2022 23:09:14 +0000
Message-ID: <149729.rc819975591@nixpkgs.nixlore.dev>
In-Reply-To: <149729.rc819971983@nixpkgs.nixlore.dev>
References: <149729@nixpkgs.nixlore.dev> <149729.rc819971983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149729#discussion_r819975591
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kiss-headers/default.nix b/pkgs/development/python-modules/kiss-headers/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    ${python.interpreter} tests/test_explain.py
> +    ${python.interpreter} tests/test_header_operation.py
> +    ${python.interpreter} tests/test_header_order.py
> +    ${python.interpreter} tests/test_headers.py
> +    ${python.interpreter} tests/test_headers_from_string.py
> +    ${python.interpreter} tests/test_headers_operation.py
> +    ${python.interpreter} tests/test_headers_reserved_keyword.py
> +    ${python.interpreter} tests/test_polymorphic.py

Wouldn't this consider all the tests? The idea is ignoring `test_serializer.py` and `test_with_http_request.py` that will try to contact an external URL
