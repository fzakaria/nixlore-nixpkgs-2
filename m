From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesctl: 3.2.1 -> 3.3.0
Date: Wed, 11 Oct 2023 04:35:02 +0000
Message-ID: <260317.rc1354043975@nixpkgs.nixlore.dev>
In-Reply-To: <260317.patch.915680155f67@nixpkgs.nixlore.dev>
References: <260317@nixpkgs.nixlore.dev> <260317.patch.915680155f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260317#discussion_r1354043975
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/limesctl/default.nix b/pkgs/applications/misc/limesctl/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "3.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "sapcc";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-TR3cFIGU5hmZuzlYUJX+84vb8gmErSIZizK9J5Ieagk=";
> +    sha256 = "sha256-zR0+tTPRdmv04t3V0KDA/hG5ZJMT2RYI3+2dkmZHdhk=";

non-blocking
```suggestion
    hash = "sha256-zR0+tTPRdmv04t3V0KDA/hG5ZJMT2RYI3+2dkmZHdhk=";
```
