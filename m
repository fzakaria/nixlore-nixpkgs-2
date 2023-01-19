From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use filtered nixpkgs source
Date: Thu, 19 Jan 2023 18:13:45 +0000
Message-ID: <204178.c1397409504@nixpkgs.nixlore.dev>
In-Reply-To: <204178@nixpkgs.nixlore.dev>
References: <204178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204178#issuecomment-1397409504
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could set the registry path to `"${channelSources}/nixos"` instead of `nixpkgs`. I've tried that, and while it removes the dependency on the `-source` tree, the final ISO size stays the same (presumably squashfs manages to deduplicate the entire thing) (EDIT: well, it decreases by 4 KB...).

If you think it's still worth doing, feel free to open a PR.
