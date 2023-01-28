From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: fix darwin build
Date: Sat, 28 Jan 2023 15:59:47 +0000
Message-ID: <213072.c1407427974@nixpkgs.nixlore.dev>
In-Reply-To: <213072@nixpkgs.nixlore.dev>
References: <213072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213072#issuecomment-1407427974
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is also a nice chance to remove the toplevel inherit, see: #204303

I don't think we're actually doing that for Darwin frameworks as of right now, see https://github.com/NixOS/nixpkgs/pull/204924#discussion_r1070611056.
