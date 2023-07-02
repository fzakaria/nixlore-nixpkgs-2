From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add wrapper
Date: Sun, 02 Jul 2023 21:46:28 +0000
Message-ID: <241119.rc1249808042@nixpkgs.nixlore.dev>
In-Reply-To: <241119.rc1249795976@nixpkgs.nixlore.dev>
References: <241119@nixpkgs.nixlore.dev> <241119.rc1249795976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241119#discussion_r1249808042
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka-unwrapped.nix b/pkgs/development/interpreters/clojure/babashka-unwrapped.nix
> @@ -0,0 +1,99 @@
> +{ lib

Makes sense, I went with `default.nix` for the unwrapped version, looking at mpv and neovim, seems the convention.
