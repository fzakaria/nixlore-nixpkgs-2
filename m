From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Sat, 27 Nov 2021 02:00:20 +0000
Message-ID: <142772.c980485656@nixpkgs.nixlore.dev>
In-Reply-To: <142772@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#issuecomment-980485656
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, lgtm? https://github.com/NixOS/nixpkgs/pull/142772/checks?check_run_id=4337947106

EDIT: Oh, I see: https://logs.nix.ci/?key=nixos/nixpkgs.142772&attempt_id=38b177fd-ad36-4964-9e59-0a320bd17006

Looks like it's a python2 library that's triggering it, not zfp itself. If this is a concern, the easiest thing might be to disable python support on aarch64. But imho the python library should be fixed.
