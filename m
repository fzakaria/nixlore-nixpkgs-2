From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: 12.1.0 -> 12.2.0
Date: Fri, 19 Aug 2022 18:34:21 +0000
Message-ID: <187418.c1220983675@nixpkgs.nixlore.dev>
In-Reply-To: <187418@nixpkgs.nixlore.dev>
References: <187418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187418#issuecomment-1220983675
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a simple option, I can imagine making the version (and hash) conditional, keeping 12.1.0 for aarch64-darwin (for now at least).  The musl patches surely don't matter there.
