From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbidled: init at unstable-2022-10-30
Date: Tue, 13 Dec 2022 07:01:39 +0000
Message-ID: <197988.rc1046725065@nixpkgs.nixlore.dev>
In-Reply-To: <197988.rc1045805277@nixpkgs.nixlore.dev>
References: <197988@nixpkgs.nixlore.dev> <197988.rc1045805277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197988#discussion_r1046725065
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mbidled/default.nix b/pkgs/tools/networking/mbidled/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    libev openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "run command on mailbox change";
> +    homepage = "https://github.com/zsugabubus/mbidled";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ laalsaas ];

Upstream provides no information on whether this is supposed to run on darwin. I guess the author uses linux and doesn't really care about mac support, but as long as it's all posix C, it should run on macos anyways, but i can't check since i don't own a mac.
