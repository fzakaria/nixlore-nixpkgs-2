From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Tue, 26 Apr 2022 21:05:58 +0000
Message-ID: <169733.c1110248448@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-1110248448
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system profiles directory might still contain useful information. The symlinks there have modification times that reflect the time of `nixos-rebuild` installing that link. Reinstallations (`nixos-rebuild switch` or `nixos-rebuild boot`) don't seem to affect the modification time.
