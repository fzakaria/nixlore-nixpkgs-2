From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bob: init at 0.5.3
Date: Mon, 05 Sep 2022 18:00:04 +0000
Message-ID: <189832.rc963076515@nixpkgs.nixlore.dev>
In-Reply-To: <189832.patch.16f6463c6c09@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev> <189832.patch.16f6463c6c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832#discussion_r963076515
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A build system for microservices";
> +    homepage    = "https://bob.build";
> +    license     = licenses.asl20;
> +    platforms   = platforms.unix;
> +    maintainers = [ "zuzuleinen" ];

```suggestion
    maintainers = with maintainers; [ zuzuleinen ];
```
And add yourself to maintainer-list.
