From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odig: Init at 0.0.9
Date: Tue, 04 Jul 2023 20:09:41 +0000
Message-ID: <241493.c1620685182@nixpkgs.nixlore.dev>
In-Reply-To: <241493@nixpkgs.nixlore.dev>
References: <241493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241493#issuecomment-1620685182
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find the name of `buildTopkgPackage` poorly chosen. Contrary to what you wrote, this function does not build a package: it makes a derivation. In `nix` context, “build” usually refers to what happens when `nix build` is run.

I doubt about the validity of that assertion:
>  this function would greatly simplify adding more

I’d be pleased to be proven wrong.
