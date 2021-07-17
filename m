From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debugedit-unstable: init at e04296ddf / 2021-07-05
Date: Sat, 17 Jul 2021 15:05:40 +0000
Message-ID: <130419.rc671707760@nixpkgs.nixlore.dev>
In-Reply-To: <130419.rc671700443@nixpkgs.nixlore.dev>
References: <130419@nixpkgs.nixlore.dev> <130419.rc671700443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130419#discussion_r671707760
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/debugedit/default.nix b/pkgs/development/tools/misc/debugedit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  preBuild = ''
> +    patchShebangs scripts/find-debuginfo.in
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "debugedit provides programs and scripts for creating debuginfo and source file distributions, collect build-ids and rewrite source paths in DWARF data for debugging, tracing and profiling.";

I copied the description straight from the first visible thing on the website. If we want to diverge from that I'll just remove the first word, capitaiize the second, and remove the period.Weird to ask for capitalization but no punctuation, but that's out of scope here *shrug*.
