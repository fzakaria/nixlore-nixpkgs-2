From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fcitx5: 5.0.3 -> 5.0.4
Date: Fri, 15 Jan 2021 15:51:29 +0000
Message-ID: <109426.rc558396758@nixpkgs.nixlore.dev>
In-Reply-To: <109426.rc558026726@nixpkgs.nixlore.dev>
References: <109426@nixpkgs.nixlore.dev> <109426.rc558026726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109426#discussion_r558396758
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/sources.json b/pkgs/tools/inputmethods/fcitx5/sources.json
> @@ -0,0 +1,79 @@
> +{

Then it must be `/etc/nix/nix.conf` that caused the problem. Anyway, I'm not gonna bother wasting time on nix-prefetch. While it might not be a good idea to cram the sources of a set of packages into one file in general, I think it is justified in my case, where all of the packages are owned by the same organization, maintained by the same guy, and usually released at the same time.
