From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: 0.105 -> 0.108
Date: Wed, 18 Nov 2020 13:40:25 +0000
Message-ID: <98423.rc526094582@nixpkgs.nixlore.dev>
In-Reply-To: <98423.rc526029717@nixpkgs.nixlore.dev>
References: <98423@nixpkgs.nixlore.dev> <98423.rc526029717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98423#discussion_r526094582
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
> @@ -22,13 +22,13 @@ let
> [...]
> +  version = "0.108";
>  
>    src = fetchFromGitHub {
>      owner = "telepresenceio";
>      repo = "telepresence";
>      rev = version;
> -    sha256 = "0fccbd54ryd9rcbhfh5lx8qcc3kx3k9jads918rwnzwllqzjf7sg";
> +    sha256 = "1bidsmxgw4dyx1pb1kxawpza78lw5f3g4l0ym0sqxlvwg6kjqi4f";

Seems to happen here too. Doesn't look like anything weird has been happening, the tag is dated to 2020-09-10, weeks before this PR. Maybe @benlivingood-wf had a previous patch that he updated, but forgot to change the hash? It's not like I haven't made that mistake before...
