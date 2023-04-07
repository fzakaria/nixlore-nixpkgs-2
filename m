From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-mpi: init at 2021.8.0
Date: Fri, 07 Apr 2023 15:45:29 +0000
Message-ID: <223471.rc1160789844@nixpkgs.nixlore.dev>
In-Reply-To: <223471.rc1157842380@nixpkgs.nixlore.dev>
References: <223471@nixpkgs.nixlore.dev> <223471.rc1157842380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223471#discussion_r1160789844
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
> @@ -147,7 +147,7 @@ stdenv.mkDerivation {
>  
>  ### Switching the MPI implementation {#sec-overlays-alternatives-mpi}
>  
> -All programs that are built with [MPI](https://en.wikipedia.org/wiki/Message_Passing_Interface) support use the generic attribute `mpi` as an input. At the moment Nixpkgs natively provides two different MPI implementations:
> +All programs that are built with [MPI](https://en.wikipedia.org/wiki/Message_Passing_Interface) support use the generic attribute `mpi` as an input. At the moment Nixpkgs natively provides several different MPI implementations:

Fixed. Also removed ``at the moment``
