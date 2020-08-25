From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Tue, 25 Aug 2020 08:20:22 +0000
Message-ID: <91213.c679879795@nixpkgs.nixlore.dev>
In-Reply-To: <91213@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#issuecomment-679879795
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think removing `perl` from systemPackages is a good idea. In addition to being a general purpose language, it is frequently used for oneliners, as a awk/grep/sed/etc replacement in shell scripts, etc.
