From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Sun, 06 Nov 2022 04:56:36 +0000
Message-ID: <199077.rc1014769308@nixpkgs.nixlore.dev>
In-Reply-To: <199077.rc1014722674@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.rc1014722674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1014769308
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -272,6 +272,11 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>    apply patches. This means that your hashes are out-of-date and the (previously required) attributes `name` and `version`
>    are no longer accepted.
> 
> +- The Syncthing service now only allows absolute paths---starting with `/` or
> +  `~/`---for `services.syncthing.folders.<name>.path`.
> +  In a future release relative paths will be allowed again and interpreted

> we'll just allow writing a path without a preceding / or ~/, and we'll treat them as relative

Is that not a relative path? The current wording seems fine to me. I've never heard of an "implicit path"
