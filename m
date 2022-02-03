From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbgpd: 6.8p0 -> 7.2
Date: Thu, 03 Feb 2022 15:26:46 +0000
Message-ID: <154986.r872006325@nixpkgs.nixlore.dev>
In-Reply-To: <154986@nixpkgs.nixlore.dev>
References: <154986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154986#pullrequestreview-872006325
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using two Github sources as inputs, one can just use the upstream provided tarball, thereby avoiding the dependency on autotools. The diff in #156734 was using it just fine.
