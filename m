From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatfiles: init at 2020-06-16
Date: Wed, 24 Feb 2021 07:28:00 +0000
Message-ID: <90583.rc581688445@nixpkgs.nixlore.dev>
In-Reply-To: <90583.patch.25559f601b85@nixpkgs.nixlore.dev>
References: <90583@nixpkgs.nixlore.dev> <90583.patch.25559f601b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90583#discussion_r581688445
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatfiles/default.nix b/pkgs/tools/misc/whatfiles/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1l326ra8x38f3v99b7izcg6rwrl6dxps9xbp6ca0r711fdgaf1lg";
> +  };
> +
> +  installPhase = ''
> +    install -Dm755 bin/whatfiles $out/bin/whatfiles
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
