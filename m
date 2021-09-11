From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/doc: Convert more articles to CommonMark
Date: Sat, 11 Sep 2021 18:29:28 +0000
Message-ID: <137082.rc706646917@nixpkgs.nixlore.dev>
In-Reply-To: <137082.rc706646782@nixpkgs.nixlore.dev>
References: <137082@nixpkgs.nixlore.dev> <137082.rc706646782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137082#discussion_r706646917
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -0,0 +1,479 @@
> [...]
> +You can safely ignore `parted`\'s informational message about needing to
> +update /etc/fstab.
> +:::
> +
> +1.  Create a *GPT* partition table.
> +
> +    ```ShellSession
> +    # parted /dev/sda -- mklabel gpt

The main motivation to replace those is because I am not sure how `ShellSession` will render `#` as this is a comment in shell. So maybe check and keep `#` if it is fine otherwise `$` might be better.
