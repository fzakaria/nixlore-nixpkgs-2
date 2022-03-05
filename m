From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotktrix: init at 0.1.1
Date: Sat, 05 Mar 2022 19:31:45 +0000
Message-ID: <162571.rc820140148@nixpkgs.nixlore.dev>
In-Reply-To: <162571.patch.fbd9d49ba5f8@nixpkgs.nixlore.dev>
References: <162571@nixpkgs.nixlore.dev> <162571.patch.fbd9d49ba5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162571#discussion_r820140148
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gotktrix/default.nix b/pkgs/applications/networking/instant-messengers/gotktrix/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  # Checking requires a working display
> +  doCheck = false;
> +  meta = with lib; {
> +    description = "Matrix client in Go and GTK4";

```suggestion
    description = "Matrix client written in Go and GTK4";
```
