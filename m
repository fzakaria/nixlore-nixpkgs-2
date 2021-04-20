From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cue: 0.3.0 -> 0.3.2
Date: Tue, 20 Apr 2021 16:38:31 +0000
Message-ID: <119926.rc616857023@nixpkgs.nixlore.dev>
In-Reply-To: <119926.patch.7c1a61aca441@nixpkgs.nixlore.dev>
References: <119926@nixpkgs.nixlore.dev> <119926.patch.7c1a61aca441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119926#discussion_r616857023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
> @@ -2,12 +2,12 @@
> [...]
>    src = fetchgit {
>      url = "https://cue.googlesource.com/cue";
>      rev = "v${version}";
> -    sha256 = "1h3809xgmn7dr57i3cnifr7r555i3zh3kfsv0gxa9nd7068w19xm";
> +    sha256 = "0rfgpq4dyd3zm07vcjzn5vv0dhvvryrarxc50sd2pxagbq5cqc8l";
>    };
>  
>    vendorSha256 = "10kvss23a8a6q26a7h1bqc3i0nskm2halsvc9wdv9zf9qsz7zjkp";

Please add ``-s -m`` to buildFlagsArray.
