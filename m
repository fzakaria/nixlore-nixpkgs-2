From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Fix installed version regexp
Date: Sat, 02 Oct 2021 01:25:08 +0000
Message-ID: <140046.c932656430@nixpkgs.nixlore.dev>
In-Reply-To: <140046@nixpkgs.nixlore.dev>
References: <140046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140046#issuecomment-932656430
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this commit would solve that issue, but I don't believe it's in the current systemd used in NixOS yet:
https://github.com/systemd/systemd/commit/e5a8b4b593e7da1823f3258f7b4e7f2d370a7c3c
And we should probably also add `--graceful` to the options.
