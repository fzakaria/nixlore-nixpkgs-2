From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow_2: add TensorFlow 2 as a library
Date: Mon, 11 Jan 2021 17:31:11 +0000
Message-ID: <103292.rc555219405@nixpkgs.nixlore.dev>
In-Reply-To: <103292.rc529847460@nixpkgs.nixlore.dev>
References: <103292@nixpkgs.nixlore.dev> <103292.rc529847460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103292#discussion_r555219405
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow/bin_2.nix b/pkgs/development/libraries/science/math/tensorflow/bin_2.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "C API for TensorFlow";
> +    homepage = "https://www.tensorflow.org/install/lang_c";
> +    license = licenses.asl20;
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +    maintainers = with maintainers; [ basvandijk ];

No, I was hoping he'd review and take it under his wing.
