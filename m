From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Chatty and feedbackd
Date: Sun, 16 Aug 2020 14:16:41 +0000
Message-ID: <94820.rc471118173@nixpkgs.nixlore.dev>
In-Reply-To: <94820.patch.0fda71ac82cb@nixpkgs.nixlore.dev>
References: <94820@nixpkgs.nixlore.dev> <94820.patch.0fda71ac82cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94820#discussion_r471118173
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -70,6 +70,7 @@ mapAliases ({
>    casperjs = throw "casperjs has been removed, it was abandoned by upstream and broken.";
>    catfish = xfce.catfish; # added 2019-12-22
>    cgmanager = throw "cgmanager was deprecated by lxc and therefore removed from nixpkgs."; # added 2020-06-05
> +  chatty-with-plugins = chatty; # added 2020-08-16

Why add an legacy alias when this never existed?
