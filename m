From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsWithPackages: fix logic of adding EMACSNATIVELOADPATH
Date: Fri, 25 Aug 2023 12:23:08 +0000
Message-ID: <251285.rc1305593139@nixpkgs.nixlore.dev>
In-Reply-To: <251285.patch.0fb42f12b680@nixpkgs.nixlore.dev>
References: <251285@nixpkgs.nixlore.dev> <251285.patch.0fb42f12b680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251285#discussion_r1305593139
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.sh b/pkgs/build-support/emacs/wrapper.sh
> @@ -23,6 +23,11 @@ else
>      newLoadPath+=("")
>  fi
>  
> +# NOTE: Even though we treat EMACSNATIVELOADPATH like EMACSLOADPATH in

Can you squash this modification along with the other one https://github.com/NixOS/nixpkgs/pull/251285/commits/a3a144232d78831dbb170cf999206d7f071961f2 modifying the code?
