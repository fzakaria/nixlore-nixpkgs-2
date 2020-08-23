From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Chatty and feedbackd
Date: Sun, 23 Aug 2020 15:14:03 +0000
Message-ID: <94820.rc475231057@nixpkgs.nixlore.dev>
In-Reply-To: <94820.rc471118173@nixpkgs.nixlore.dev>
References: <94820@nixpkgs.nixlore.dev> <94820.rc471118173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94820#discussion_r475231057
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

I do not see a reason for adding a longer name for `chatty-with-plugins` when `chatty` allows setting `plugins` argument too. Also this file is oriented more towards lesser aliases and can be disabled using `allowAliases = false`.
