From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debugedit-unstable: init at e04296ddf / 2021-07-05
Date: Sat, 17 Jul 2021 18:33:44 +0000
Message-ID: <130419.rc671729298@nixpkgs.nixlore.dev>
In-Reply-To: <130419.rc671700957@nixpkgs.nixlore.dev>
References: <130419@nixpkgs.nixlore.dev> <130419.rc671700957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130419#discussion_r671729298
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/debugedit/default.nix b/pkgs/development/tools/misc/debugedit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "debugedit provides programs and scripts for creating debuginfo and source file distributions, collect build-ids and rewrite source paths in DWARF data for debugging, tracing and profiling.";
> +    homepage = "https://sourceware.org/debugedit/";
> +    license = licenses.gpl2Plus;

Yes, but I was insufficiently observant to notice that on the home page. :)
