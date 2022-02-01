From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport-21.11] evolution-data-server: 3.42.1 -> 3.42.3
Date: Tue, 01 Feb 2022 19:46:07 +0000
Message-ID: <156318.c1027221739@nixpkgs.nixlore.dev>
In-Reply-To: <156318@nixpkgs.nixlore.dev>
References: <156318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156318#issuecomment-1027221739
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: attribute 'bijiben' missing
> 
>        at /???/.cache/nixpkgs-review/pr-156318-1/build.nix:20:9:
> 
>            19|         gnome-photos
>            20|         gnome."bijiben"
>              |         ^
>            21|         gnome."file-roller"
> ```

addressed in https://github.com/Mic92/nixpkgs-review/pull/254
