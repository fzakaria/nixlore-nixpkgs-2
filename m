From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplug: init at 0.4.0
Date: Fri, 20 Aug 2021 16:09:12 +0000
Message-ID: <134949.rc693061511@nixpkgs.nixlore.dev>
In-Reply-To: <134949.patch.de85b9bb8f93@nixpkgs.nixlore.dev>
References: <134949@nixpkgs.nixlore.dev> <134949.patch.de85b9bb8f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134949#discussion_r693061511
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/inputplug/default.nix b/pkgs/tools/X11/inputplug/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  cargoSha256 = "1j38354n318ap3akbjma0milgngyj3rlhkziq1mh8p8c8p0x0van";
> +
> +  meta = with lib; {
> +    description = "Monitor XInput events and run arbitrary scripts on hierarchy change events";
> +    homepage = "https://github.com/andrewshadura/inputplug";
> +    license = [ licenses.mit ];
> +    maintainers = [ maintainers.jecaro ];

```suggestion
    maintainers = with maintainers; [ jecaro ];
```
