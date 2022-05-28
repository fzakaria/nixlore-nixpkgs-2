From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: add maintainer script getHashes
Date: Sat, 28 May 2022 18:57:58 +0000
Message-ID: <174765.rc884167422@nixpkgs.nixlore.dev>
In-Reply-To: <174765.rc884146529@nixpkgs.nixlore.dev>
References: <174765@nixpkgs.nixlore.dev> <174765.rc884146529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174765#discussion_r884167422
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/getHashes.sh b/pkgs/shells/powershell/getHashes.sh
> @@ -0,0 +1,40 @@
> [...]
> +
> +        hash=$(nix hash path $exDest)
> +
> +        output=""
> +        output+=$'\n'"$plat $arch"
> +        output+=$'\n'"$hash"
> +        output+=$'\n\n\n'
> +        echo "$output" >&2

I removed it
