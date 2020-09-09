From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: allow loading external extensions
Date: Wed, 09 Sep 2020 07:01:23 +0000
Message-ID: <95114.c689351565@nixpkgs.nixlore.dev>
In-Reply-To: <95114@nixpkgs.nixlore.dev>
References: <95114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95114#issuecomment-689351565
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my `inkscape-with-extensions` doesn't have links to the hexmap files in its extensions directory, on both linux and macos

Did you add it to the `inkscapeExtensions` attribute? I followed the convention by vscode to have this list empty by default, you only get the extensions that you add yourself.

> could you not have used `symlinkJoin` from `pkgs/build-support/trivial-builders.nix` instead of writing your own linking loop?

Possibly! I'll give it a try later.
