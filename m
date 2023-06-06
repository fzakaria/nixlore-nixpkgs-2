From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Tue, 06 Jun 2023 15:09:03 +0000
Message-ID: <236278.rc1219827908@nixpkgs.nixlore.dev>
In-Reply-To: <236278.patch.a18dd04d4670@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev> <236278.patch.a18dd04d4670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#discussion_r1219827908
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ronin/Gemfile.lock b/pkgs/tools/security/ronin/Gemfile.lock
> @@ -1,19 +1,19 @@
>  GEM
>    remote: https://rubygems.org/
>    specs:
> -    activemodel (7.0.4.3)

I'm not the most Ruby fluent. Is this update because you've added the 4 gems as dependencies and this caused a re-lock of the Gemfile.lock?
