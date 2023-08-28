From: "matusf" <matusf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Mon, 28 Aug 2023 06:23:42 +0000
Message-ID: <249464.rc1306959507@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305962737@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305962737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1306959507
X-GitHub-Login: matusf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/euclid3/default.nix b/pkgs/development/python-modules/euclid3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "euclid3"
> +  ];
> +
> +  meta = with lib; {
> +    description = "2D and 3D vector, matrix, quaternion and geometry module.";
> +    homepage = "http://code.google.com/p/pyeuclid/";

Maybe temporary outage? Here is what I see:
```
> curl -iL http://code.google.com/p/pyeuclid/
HTTP/1.1 301 Moved Permanently
Content-Type: text/html; charset=utf-8
Location: https://code.google.com/archive/p/pyeuclid
X-Cloud-Trace-Context: 01e9eeda7ec89b111113a686f0e3a287
Date: Mon, 28 Aug 2023 06:22:42 GMT
Server: Google Frontend
Content-Length: 291

HTTP/2 200 
date: Mon, 28 Aug 2023 06:22:42 GMT
expires: Mon, 28 Aug 2023 06:32:42 GMT
cache-control: public, max-age=600
etag: "eunJCg"
x-cloud-trace-context: 798e5f2709bfceacaa407394ef4bef2b
content-type: text/html
server: Google Frontend
alt-svc: h3=":443"; ma=2592000,h3-29=":443"; ma=2592000
```
