From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] universal-ctags: bump to p5.9.20210124.0 from git tags
Date: Mon, 01 Feb 2021 01:16:08 +0000
Message-ID: <111216.c770497951@nixpkgs.nixlore.dev>
In-Reply-To: <111216@nixpkgs.nixlore.dev>
References: <111216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111216#issuecomment-770497951
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed another commit to downgrade the version to make `aarch64-linux` build. The issue is very similar to this one:

* https://github.com/alsa-project/alsa-firmware/issues/3

The common thing being `ax_prog_cc_for_build.m4` and the error log message. I don't know how to fix it properly.

cc @flokli
