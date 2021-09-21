From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose-wait: init at 2.9.0
Date: Tue, 21 Sep 2021 09:29:52 +0000
Message-ID: <138777.rc712864723@nixpkgs.nixlore.dev>
In-Reply-To: <138777.patch.0a470d29cc40@nixpkgs.nixlore.dev>
References: <138777@nixpkgs.nixlore.dev> <138777.patch.0a470d29cc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138777#discussion_r712864723
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11004,6 +11004,11 @@
>      githubId = 9870613;
>      name = "Hubert Mühlhans";
>    };
> +  tristanpemble = {
> +    email = "tpemble@gmail.com";
> +    github = "tristanpemble"; 
> +    name = "Tristan Pemble";
> +  };

Please do the `maintainers/maintainer-list.nix` edit in a separate commit `maintainers: add tristanpemble`.

Please also add `githubId` information, you can get this by checking https://api.github.com/users/tristanpemble (it should be `2466322`), [otherwise CI will fail](https://gist.github.com/GrahamcOfBorg/a229b8de82f05ac6e1106cd6c8c3d73f#file-ofborg-eval-lib-tests-L64).

Will be also nice to remove the trailing whitespace at the `github` line.
