From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resilio-sync: 2.7.2 -> 2.7.3
Date: Wed, 30 Mar 2022 07:54:02 +0000
Message-ID: <166268.rc838227827@nixpkgs.nixlore.dev>
In-Reply-To: <166268.rc838018137@nixpkgs.nixlore.dev>
References: <166268@nixpkgs.nixlore.dev> <166268.rc838018137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166268#discussion_r838227827
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/resilio-sync/default.nix b/pkgs/applications/networking/resilio-sync/default.nix
> @@ -10,14 +10,14 @@ let
> [...]
>      sha256 = {
> -      x86_64-linux = "0gar5lzv1v4yqmypwqsjnfb64vffzn8mw9vnjr733fgf1pmr57hf";
> -      i686-linux   = "1bws7r86h1vysjkhyvp2zk8yvxazmlczvhjlcayldskwq48iyv6w";
> -      aarch64-linux = "0j8wk5cf8bcaaqxi8gnqf1mpv8nyfjyr4ibls7jnn2biqq767af2";
> +      x86_64-linux = "sha256-DYQs9KofHkvtlsRQHRLwQHoHwSZkr40Ih0RVAw2xv3M=";
> +      i686-linux = "sha256-PFKVBs0KthG4tuvooHkAciPhNQP0K8oi2LyoRUs5V7I=";
> +      aarch64-linux = "sha256-o2DlYOBTkFhQMEDJySlVSNlVqLNbBzacyv2oTwxrXto=";
>      }.${stdenv.hostPlatform.system};

Wouldn't that be caught by this block:
https://github.com/NixOS/nixpkgs/blob/732d35fbf005b8f9b17c502b7c7836aa496dab01/pkgs/applications/networking/resilio-sync/default.nix#L4-L8
