From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: allow `@chown` syscalls when using unix sockets
Date: Wed, 14 Dec 2022 13:42:58 +0000
Message-ID: <205865.c1351375669@nixpkgs.nixlore.dev>
In-Reply-To: <205865@nixpkgs.nixlore.dev>
References: <205865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205865#issuecomment-1351375669
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Grafana won't be able to change group to anything the grafana user is not a member of.

Oh, of course. :facepalm:

Test works now. Thanks!
