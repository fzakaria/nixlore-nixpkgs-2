From: "damccull" <damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: SpiderOakONE Backup
Date: Fri, 16 Aug 2024 11:18:43 +0000
Message-ID: <258742.c2293320773@nixpkgs.nixlore.dev>
In-Reply-To: <258742@nixpkgs.nixlore.dev>
References: <258742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258742#issuecomment-2293320773
X-GitHub-Login: damccull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also want to use this, but fyi, it's already in nixpkgs. It just can't find the download source, indicating that SpiderOAK the company probably removed the download location. It's trying to get it from https://spideroak.com/release/spideroak/slack_tar_x64, but that no longer seems to exist.

This link, however, does work to download the tarball: https://spideroak-releases.s3.us-east-2.amazonaws.com/SpiderOakONE-7.5.0-slack_tar_x64.tgz

It's found on this page: https://crossclave.com/opendownload/

Lastly, it's weirdly found under networking in the repo (https://github.com/NixOS/nixpkgs/blob/9b9a8e31dc796f806486dd8b87c8945e3c3699e9/pkgs/applications/networking/spideroak/default.nix). I would have expected to find it under backup. Dunno if that's important or not.
