From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sat, 01 Jan 2022 05:53:53 +0000
Message-ID: <153038.rc777084753@nixpkgs.nixlore.dev>
In-Reply-To: <153038.patch.e5e46f1add33@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.patch.e5e46f1add33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r777084753
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -289,6 +289,46 @@
>  , "textlint-rule-unexpanded-acronym"
>  , "textlint-rule-write-good"
>  , "thelounge"
> +, "thelouge-theme-infinite"

Might remove this one. It doesn't have a source repository attached to it's NPM entry, and it hasn't been updated in 2 years. (I automated the retrieval of this list, so that's my bad.)
