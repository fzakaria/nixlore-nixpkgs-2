From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topicctl: init at 1.1.1
Date: Thu, 11 Nov 2021 13:30:24 +0000
Message-ID: <145360.rc747500250@nixpkgs.nixlore.dev>
In-Reply-To: <145360.rc746697367@nixpkgs.nixlore.dev>
References: <145360@nixpkgs.nixlore.dev> <145360.rc746697367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145360#discussion_r747500250
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topicctl/default.nix b/pkgs/tools/misc/topicctl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A tool for easy, declarative management of Kafka topics";
> +    inherit (src.meta) homepage;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ eskytthe srhb ];
> +    platforms = platforms.unix;

Thanks @legendofmiracles - platforms removed
