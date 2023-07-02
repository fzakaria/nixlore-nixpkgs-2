From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add wrapper
Date: Sun, 02 Jul 2023 21:34:43 +0000
Message-ID: <241119.rc1249799270@nixpkgs.nixlore.dev>
In-Reply-To: <241119.rc1249795976@nixpkgs.nixlore.dev>
References: <241119@nixpkgs.nixlore.dev> <241119.rc1249795976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241119#discussion_r1249799270
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka-unwrapped.nix b/pkgs/development/interpreters/clojure/babashka-unwrapped.nix
> @@ -0,0 +1,99 @@
> +{ lib

Or this is the `default.nix` and the other is the `wrapper.nix`. Not sure how is the common way to organize this.

`mpv` is again a good example.
