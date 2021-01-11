From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow_2: add TensorFlow 2 as a library
Date: Mon, 11 Jan 2021 17:39:25 +0000
Message-ID: <103292.rc555224668@nixpkgs.nixlore.dev>
In-Reply-To: <103292@nixpkgs.nixlore.dev>
References: <103292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103292#discussion_r555224668
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1508,11 +1508,23 @@ in
> [...]
> +  };
> +
>    libtensorflow =
>      if python.pkgs.tensorflow ? libtensorflow
>      then python.pkgs.tensorflow.libtensorflow
>      else libtensorflow-bin;
>  
> +  libtensorflow_2 =

We already dropped python3.pkgs.tensorflow1 in master. You can also just update libtensorflow to version 2?
