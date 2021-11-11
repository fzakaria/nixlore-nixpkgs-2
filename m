From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update Release Notes 21.11, adding Dyalog APL to interpreters
Date: Thu, 11 Nov 2021 17:28:52 +0000
Message-ID: <137054.rc747689599@nixpkgs.nixlore.dev>
In-Reply-To: <137054.rc706614913@nixpkgs.nixlore.dev>
References: <137054@nixpkgs.nixlore.dev> <137054.rc706614913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137054#discussion_r747689599
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dyalog/default.nix b/pkgs/development/interpreters/dyalog/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    url = "https://www.dyalog.com/uploads/php/download.dyalog.com/download.php?file=${shortVersion}/linux_64_${version}_unicode.x86_64.deb";
> +      sha256 = "sha256:03rb9539xd882lk9mwc3m041a6rjdlfihrnfkk9y7rmkfyqrnq2v";
> +  };
> +
> +  pname = "dyalog-apl";
> +  version = "18.0.40684";
> +
> +  shortVersion = lib.concatStringsSep "." (lib.take 2 (lib.splitString "." version));

resolved in https://github.com/NixOS/nixpkgs/pull/137054/commits/dde49e39141bfc381456bef25a1a6c18a50696f2
