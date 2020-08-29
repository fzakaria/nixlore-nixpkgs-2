From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: init at 0.11.0
Date: Sat, 29 Aug 2020 22:43:55 +0000
Message-ID: <96569.rc479697161@nixpkgs.nixlore.dev>
In-Reply-To: <96569.patch.9ff28ce74325@nixpkgs.nixlore.dev>
References: <96569@nixpkgs.nixlore.dev> <96569.patch.9ff28ce74325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96569#discussion_r479697161
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "sentriz";
> +    repo = "gonic";
> +    inherit rev sha256;
> +  };
> +
> +in
> +buildGoPackage {
> +  pname = "gonic-${version}";

```
$ nix-instantiate --eval --strict -A gonic.name
"gonic-0.11.0-0.11.0"
```
