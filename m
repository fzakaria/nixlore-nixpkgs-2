From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] identity: init at 0.5.0
Date: Wed, 29 Mar 2023 13:56:33 +0000
Message-ID: <223048.rc1151986840@nixpkgs.nixlore.dev>
In-Reply-To: <223048.patch.89c1b3c5a7dd@nixpkgs.nixlore.dev>
References: <223048@nixpkgs.nixlore.dev> <223048.patch.89c1b3c5a7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223048#discussion_r1151986840
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/identity/default.nix b/pkgs/applications/graphics/identity/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  version = "0.5.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "YaLTeR";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0l2v07pvcqi6mq8xw7n88jg0w03lj7cld5vm0r08i7mhrmavc4k4";

Use SRI hash.
