From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Thu, 30 Dec 2021 00:11:40 +0000
Message-ID: <146795.c1002820732@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-1002820732
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura, oh right, indeed `opt/Tetrd/bin/tetrd` does not segfaults like `opt/Tetrd/tetrd`, the directory layout is confusing, and I guess `systemPackages = [ pkgs.tetrd ];` will not find `opt/Tetrd/bin/tetrd` without dropping the `opt/Tetrd/` part.
