From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auslogger init at 0.1.4
Date: Thu, 11 Aug 2022 11:28:38 +0000
Message-ID: <186083.r1069564663@nixpkgs.nixlore.dev>
In-Reply-To: <186083@nixpkgs.nixlore.dev>
References: <186083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186083#pullrequestreview-1069564663
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Compiled successfully, runs after creating the `~/.config/auslogger` directory by hand.

You might need to set `meta.platforms = lib.platforms.unix;` as the package is not for MacOS.

Reviewed-by: danth <danth@users.noreply.github.com>
