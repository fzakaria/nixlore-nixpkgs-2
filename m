From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/doc: Convert more articles to CommonMark
Date: Sun, 12 Sep 2021 02:13:03 +0000
Message-ID: <137082.rc706729672@nixpkgs.nixlore.dev>
In-Reply-To: <137082.rc706695287@nixpkgs.nixlore.dev>
References: <137082@nixpkgs.nixlore.dev> <137082.rc706695287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137082#discussion_r706729672
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/containers.chapter.md b/nixos/doc/manual/administration/containers.chapter.md
> @@ -0,0 +1,28 @@
> [...]
> +command `nixos-container`, and declaratively, by specifying them in your
> +`configuration.nix`. The declarative approach implies that containers
> +get upgraded along with your host system when you run `nixos-rebuild`,
> +which is often not what you want. By contrast, in the imperative
> +approach, containers are configured and updated independently from the
> +host system.
> +
> +```{=docbook}

This is suggested in #136987, I think this is just a workaround for now.
