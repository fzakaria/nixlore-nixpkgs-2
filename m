From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: Support building from Git checkouts
Date: Sun, 09 Jan 2022 22:46:46 +0000
Message-ID: <154129.rc780841722@nixpkgs.nixlore.dev>
In-Reply-To: <154129.rc780812889@nixpkgs.nixlore.dev>
References: <154129@nixpkgs.nixlore.dev> <154129.rc780812889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154129#discussion_r780841722
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -1,12 +1,19 @@
> [...]
>  let
>    version = "5.8";
> -
> -  documentation = fetchurl {
> -    url = "mirror://sourceforge/zsh/zsh-${version}-doc.tar.xz";
> -    sha256 = "1i6wdzq6rfjx5yjrpzan1jf50hk2pfzy5qib9mb7cnnbjfar6klv";
> -  };
>  in

I think it should be fine to leave there as a bunch of different derivations in `nixpkgs` use this pattern instead of `rec`
