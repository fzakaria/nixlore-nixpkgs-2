From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sun, 19 Dec 2021 19:37:00 +0000
Message-ID: <146795.c997448770@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-997448770
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura, the `tetrd.nix` module you've posted just adds a `/etc/systemd/system/tetrd.service` file, so be sure it contains the very same options than your working `systemd-run` call.
