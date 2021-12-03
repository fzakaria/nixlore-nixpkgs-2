From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Fri, 03 Dec 2021 18:28:33 +0000
Message-ID: <145610.rc762157097@nixpkgs.nixlore.dev>
In-Reply-To: <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r762157097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -41,6 +42,7 @@ assert wolfsslSupport -> wolfssl != null;
>  assert scpSupport -> libssh2 != null;
>  assert c-aresSupport -> c-ares != null;
>  assert brotliSupport -> brotli != null;
> +assert gsaslSupport -> gsasl != null;

This line has the same problem.
