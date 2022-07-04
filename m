From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: init at 8.0.0
Date: Mon, 04 Jul 2022 13:46:26 +0000
Message-ID: <179990.rc913021940@nixpkgs.nixlore.dev>
In-Reply-To: <179990.rc912477924@nixpkgs.nixlore.dev>
References: <179990@nixpkgs.nixlore.dev> <179990.rc912477924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179990#discussion_r913021940
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11461,6 +11461,12 @@
>      githubId = 543055;
>      name = "Shadaj Laddad";
>    };
> +  shadowrz = {
> +    email = "23130178+ShadowRZ@users.noreply.github.com";

There are other maintainers that uses a email like this. Actually the commit https://github.com/NixOS/nixpkgs/commit/64eb5ec86305e6547d5a7a37efda936584fbbafc uses such email address.

Also:
```console
$ sed -ne '/users.noreply.github.com/p' maintainers/maintainer-list.nix | wc -l
59
```

Anyway if this is undesired I'll change that.
