From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Mon, 11 Jan 2021 17:11:39 +0000
Message-ID: <108983.rc555206559@nixpkgs.nixlore.dev>
In-Reply-To: <108983.rc554653699@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev> <108983.rc554653699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#discussion_r555206559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -7,8 +7,9 @@
>  , ncurses
>  , readline
>  , which
> +, mpi
>  , python ? null
> -, mpi ? null
> +, useMpi ? false

Packages belonging to an option belong after them in the line or in the next line ideally.
