From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topicctl: init at 1.1.1
Date: Wed, 10 Nov 2021 15:24:42 +0000
Message-ID: <145360.rc746697367@nixpkgs.nixlore.dev>
In-Reply-To: <145360.patch.47542a80242c@nixpkgs.nixlore.dev>
References: <145360@nixpkgs.nixlore.dev> <145360.patch.47542a80242c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145360#discussion_r746697367
X-GitHub-Login: legendofmiracles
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

Set by buildGoModule
