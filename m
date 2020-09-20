From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 20 Sep 2020 22:05:07 +0000
Message-ID: <98316.c695842162@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-695842162
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is as far as I got today:

[installed_tests.patch](https://github.com/NixOS/nixpkgs/blob/gnome-3.38/pkgs/development/libraries/gjs/installed-tests-path.patch) doesn't apply to gjs. And without it the build fails with failing tests.

I created a cachix store and I pushed to it successful compilations such as `llvm_7`, `gtk3`, `glib` and `spidermonkey_78`. It's at: https://app.cachix.org/cache/gnome3-38 .

Plus, I'm testing the updates with this uncommitted changes: https://gist.githubusercontent.com/doronbehar/702da75b1e1adc40d0c31e748d6e1d77/raw/a41099afe78216cf3fb1894b436058773c71d767/gistfile1.txt .

Going to sleep now :zzz: .
