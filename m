From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: un-mark broken on darwin
Date: Mon, 15 Feb 2021 10:29:24 +0000
Message-ID: <113188.c779124871@nixpkgs.nixlore.dev>
In-Reply-To: <113188@nixpkgs.nixlore.dev>
References: <113188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113188#issuecomment-779124871
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113188` at cd6a802c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bambootracker <https://gist.github.com/fba617abcd4024ac8f9deeb5545a25a9>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/applications/audio/bambootracker/default.nix:25:3:
```
   |
25 |   patches = lib.optionals stdenv.hostPlatform.isDarwin [
   |   ^
```
