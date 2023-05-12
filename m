From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Fri, 12 May 2023 09:58:55 +0000
Message-ID: <215158.rc1192168493@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.bc764f454643@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.bc764f454643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1192168493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +          day = substring 6 2 version;
> +          hour = substring 8 2 version;
> +          minute = substring 10 2 version;
> +          date = "${year}-${month}-${day}T${hour}:${minute}+0000";
> +          abbrevHash = substring 0 12 commitHash;
> +        in
> +        ''
> +          vmVersionDate=$(date -u '+%a %b %-d %T %Y %z' -d "${date}")

same here
