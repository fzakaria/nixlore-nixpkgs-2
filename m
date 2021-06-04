From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.5.3 -> 1.7.2
Date: Fri, 04 Jun 2021 08:12:32 +0000
Message-ID: <125609.rc645379572@nixpkgs.nixlore.dev>
In-Reply-To: <125609.patch.361c9ae61a77@nixpkgs.nixlore.dev>
References: <125609@nixpkgs.nixlore.dev> <125609.patch.361c9ae61a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125609#discussion_r645379572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
> @@ -1,20 +1,21 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "rime";
> -    repo = "librime";
> +    repo = pname;
>      rev = version;
> -    sha256 = "0xskhdhk7dgpc71r39pfzxi5vrlzy90aqj1gzv8nnapq91p2awhv";
> +    sha256 = "027bav6h6k32ysxbf3jkvw5vhi6fpg1qn53f2pzpfvd0nn1s9fdh";
> +    fetchSubmodules = true;

Why do we need this?
