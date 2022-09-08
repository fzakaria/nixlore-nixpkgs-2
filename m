From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs-provided Fish shell breaks Fish's support for software distribution
Date: Thu, 08 Sep 2022 22:48:37 +0000
Message-ID: <190229.c1241312160@nixpkgs.nixlore.dev>
In-Reply-To: <190229@nixpkgs.nixlore.dev>
References: <190229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190229#issuecomment-1241312160
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Graham and I talked about this a little bit, and one potential solution (just brainstorming, really; functionality or lack thereof may make it a nonstarter) might be to make `$__fish_sysconf_dir/conf.d` a symlink to `/etc/fish/conf.d` EDIT: whether it exists or not.
