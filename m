From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 6.24.0 -> 6.25.0
Date: Fri, 08 Sep 2023 15:11:04 +0000
Message-ID: <249896.c1711825323@nixpkgs.nixlore.dev>
In-Reply-To: <249896@nixpkgs.nixlore.dev>
References: <249896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249896#issuecomment-1711825323
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change has caused a break in the calibre build because the [tags by debian](https://github.com/debian-calibre/calibre/tags) have been altered (they now include `+ds`), resulting in the failure of patch downloads. This issue probably went unnoticed, as the hash remained unchanged, allowing Nix to use a cached version of the patches. I have resolved this problem while updating calibre to version 6.26.0 in pull request #254055.
