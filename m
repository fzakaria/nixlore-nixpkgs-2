From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior-tui: init at 0.9.5
Date: Wed, 06 Jan 2021 20:17:11 +0000
Message-ID: <108592.rc552941382@nixpkgs.nixlore.dev>
In-Reply-To: <108592.rc552900049@nixpkgs.nixlore.dev>
References: <108592@nixpkgs.nixlore.dev> <108592.rc552900049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108592#discussion_r552941382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/taskwarrior-tui/default.nix b/pkgs/applications/misc/taskwarrior-tui/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kdheepak";
> +    repo = "taskwarrior-tui";
> +    rev = "v${version}";
> +    sha256 = "1348ypjphm5f46civbrcxbbahwwl2j47z1hg8ndq1cg2bh5wb8kg";
> +  };
> +
> +  # Because there's a test that requires terminal access

I think it is fine here to disable tests.
