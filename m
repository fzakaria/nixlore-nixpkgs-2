From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: rename http(s)Port to http(s)Address
Date: Tue, 15 Mar 2022 06:00:31 +0000
Message-ID: <163772.rc826606269@nixpkgs.nixlore.dev>
In-Reply-To: <163772.patch.1912ead1058a@nixpkgs.nixlore.dev>
References: <163772@nixpkgs.nixlore.dev> <163772.patch.1912ead1058a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163772#discussion_r826606269
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -467,6 +467,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - `services.mattermost.plugins` has been added to allow the declarative installation of Mattermost plugins.
>    Plugins are automatically repackaged using autoPatchelf.
>  
> +- `services.dendrite.httpPort` and `services.dendrite.httpsPort` has been replaced with `services.dendrite.httpAddress` and `services.dendrite.httpsAddress` respectively.

has -> have
