From: "liyangau" <liyangau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: 1.25.0 -> 1.26.0
Date: Thu, 10 Aug 2023 08:57:14 +0000
Message-ID: <248291.rc1289796160@nixpkgs.nixlore.dev>
In-Reply-To: <248291.rc1289688929@nixpkgs.nixlore.dev>
References: <248291@nixpkgs.nixlore.dev> <248291.rc1289688929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248291#discussion_r1289796160
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -3,13 +3,13 @@ let
>    short_hash = "86497a5";

I agree it is a hassle. I just want to keep the nix output the same as the official one. 

Is it possible to set up something to check and change this value automatically?

Just one curl command will get it.

`curl -s https://api.github.com/repos/kong/deck/tags | jq -rc '.[] | select(.name=="v1.26.0")|.commit.sha' | head -c 7 -`
