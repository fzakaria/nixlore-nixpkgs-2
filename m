From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcoro: init version 0.6
Date: Tue, 25 Oct 2022 17:25:45 +0000
Message-ID: <194669.rc1004760448@nixpkgs.nixlore.dev>
In-Reply-To: <194669.patch.add991d237b1@nixpkgs.nixlore.dev>
References: <194669@nixpkgs.nixlore.dev> <194669.patch.add991d237b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194669#discussion_r1004760448
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcoro/default.nix b/pkgs/development/libraries/libcoro/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = [ c-ares openssl.dev tl-expected ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jbaldwin/libcoro";
> +    description = "A C++20 coroutine library";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jstranik ];

```suggestion
    maintainers = with maintainers; [ jstranik ];
    platforms = platforms.linux;
```
