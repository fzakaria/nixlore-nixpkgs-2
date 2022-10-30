From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Sun, 30 Oct 2022 12:47:18 +0000
Message-ID: <198317.c1296250394@nixpkgs.nixlore.dev>
In-Reply-To: <198317@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#issuecomment-1296250394
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This started as a need to enable or disable groups of machines as remote builders depending on where I am, without having to do a rebuild. It's for convenience and could be used for some other contexts. One can even create a service, like a cron job, that generates config files for software.
