From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scd2html: init at 1.0.0
Date: Wed, 18 Oct 2023 13:53:08 +0000
Message-ID: <259582.rc1363930402@nixpkgs.nixlore.dev>
In-Reply-To: <259582.patch.7ee3760c985b@nixpkgs.nixlore.dev>
References: <259582@nixpkgs.nixlore.dev> <259582.patch.7ee3760c985b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259582#discussion_r1363930402
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scd2html/package.nix b/pkgs/by-name/sc/scd2html/package.nix

`ofborg` is throwing an error when trying to build it on [x86_64-darwin](https://logs.ofborg.org/?attempt_id=3f6d4a3f-41de-4c1e-8643-90bf0437df84&key=nixos%2Fnixpkgs.259582).

It seems to be related `fmemopen` not being available, as the program is right now, to such system.
