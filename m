From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kompute: init at 0.8.1
Date: Wed, 04 May 2022 01:29:47 +0000
Message-ID: <169891.rc864405635@nixpkgs.nixlore.dev>
In-Reply-To: <169891.rc862045800@nixpkgs.nixlore.dev>
References: <169891@nixpkgs.nixlore.dev> <169891.rc862045800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169891#discussion_r864405635
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kompute/default.nix b/pkgs/development/libraries/kompute/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      Qualcomm, NVIDIA & friends). Blazing fast, mobile-enabled,
> +      asynchronous and optimized for advanced GPU data
> +      processing usecases. Backed by the Linux Foundation"
> +    '';
> +    homepage = "https://kompute.cc/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ atila ];
> +    platforms = platforms.all;

@symphorien I just restricted it to linux. I spent some time trying to make the test run inside the nix-build, but since it doesn't have access to a vulkan compatible device it fails. I tried using swiftshader but that one is broken.
