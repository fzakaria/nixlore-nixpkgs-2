From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: module init
Date: Wed, 18 Jan 2023 21:02:48 +0000
Message-ID: <191911.c1396083922@nixpkgs.nixlore.dev>
In-Reply-To: <191911@nixpkgs.nixlore.dev>
References: <191911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191911#issuecomment-1396083922
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the wrapping of the binaries with `YDOTOOL_SOCK=$XDG_RUNTIME_DIR` as it's patched upstream: https://github.com/ReimuNotMoe/ydotool/commit/36cc6db63a47667cf27f20655553620d0580911e
