From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Thu, 08 Oct 2020 15:20:52 +0000
Message-ID: <98734.rc501806884@nixpkgs.nixlore.dev>
In-Reply-To: <98734.rc497319142@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.rc497319142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r501806884
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/zerobin/default.nix b/pkgs/applications/networking/zerobin/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # See https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495823510
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A client side encrypted pastebin";
> +    homepage = "https://0bin.net/";
> +    license = licenses.wtfpl;
> +  };

At this point I haven't used `zerobin` yet, so I'm not sure if I will care enough about it to add myself as a maintainer. For me this PR was just to give a helping hand to a friend testing `zerobin`.

AFAIK this is what it means to be a maintainer:
```
a maintainer will do a best effort to help resolving any issues
with the package explicitly brought to their attention,
and believes they can be useful in that. 
```
Source: https://logs.nix.samueldr.com/nixos-dev/2020-05-10#1589147927-1589147984;
But I have not searched the RFCs to see if there is something more.
