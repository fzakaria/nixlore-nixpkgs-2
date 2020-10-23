From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Fri, 23 Oct 2020 22:54:59 +0000
Message-ID: <100653.rc511188617@nixpkgs.nixlore.dev>
In-Reply-To: <100653.patch.7559a99131a4@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev> <100653.patch.7559a99131a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#discussion_r511188617
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/marker/default.nix b/pkgs/applications/editors/marker/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "marker";
> +  version = "2020.04.04";
> +
> +  src = fetchFromGitHub {
> +    owner = "fabiocolacio";
> +    repo = "Marker";
> +    rev = "${version}";
> +    fetchSubmodules = true;

It looks like this is vendoring https://github.com/Mandarancio/scidown. Is marker able to use a system installation of scidown? I think that would be preferable
