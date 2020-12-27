From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Sun, 27 Dec 2020 22:30:13 +0000
Message-ID: <102512.rc549171727@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r549171727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/blackmagic-desktop-video/default.nix b/pkgs/tools/video/blackmagic-desktop-video/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "11.6";
> +
> +  buildInputs = [
> +    libcxx libcxxabi
> +  ];
> +
> +  src = requireFile {
> +    name = "Blackmagic_Desktop_Video_Linux_11.6.tar.gz";

```suggestion
    name = "Blackmagic_Desktop_Video_Linux_${version}.tar.gz";
```
