From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: unstable-2021-08-30 -> unstable-2021-12-17
Date: Mon, 20 Dec 2021 18:05:15 +0000
Message-ID: <151118.rc772570289@nixpkgs.nixlore.dev>
In-Reply-To: <151118.patch.4c79e95776e1@nixpkgs.nixlore.dev>
References: <151118@nixpkgs.nixlore.dev> <151118.patch.4c79e95776e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151118#discussion_r772570289
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ngn-k/default.nix b/pkgs/development/interpreters/ngn-k/default.nix
> @@ -31,21 +31,27 @@ useStdenv.mkDerivation {
>      # make self-reference for LICENSE
>      substituteAllInPlace repl.k

You can drop this line now, since we don't rely on `@out@` anymore to find the license in the new patch, right?
