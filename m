From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Sat, 23 Jan 2021 22:06:55 +0000
Message-ID: <101796.rc563205225@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.eadb35d09891@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.eadb35d09891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r563205225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtifiles2/default.nix b/pkgs/development/libraries/libtifiles2/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = [
> +    glib
> +    libarchive
> +    libticonv
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
