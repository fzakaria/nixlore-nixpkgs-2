From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.0.26 -> 6.0.27
Date: Sun, 24 Jan 2021 12:36:35 +0000
Message-ID: <110668.rc563286068@nixpkgs.nixlore.dev>
In-Reply-To: <110668@nixpkgs.nixlore.dev>
References: <110668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110668#discussion_r563286068
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/update.sh b/pkgs/tools/security/metasploit/update.sh
> @@ -12,6 +12,7 @@ sed -i "s#refs/tags/.*#refs/tags/$latest\"#" Gemfile
>  bundler install
>  bundix
>  sed -i '/[ ]*dependencies =/d' gemset.nix
> +sed -i -e '$a\' gemset.nix

```suggestion
```
This isn't needed, it's already fixed in `bundix`.
