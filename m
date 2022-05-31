From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atop: 2.6.0 -> 2.7.1
Date: Tue, 31 May 2022 00:05:14 +0000
Message-ID: <175180.c1141548242@nixpkgs.nixlore.dev>
In-Reply-To: <175180@nixpkgs.nixlore.dev>
References: <175180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175180#issuecomment-1141548242
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So atopconvert(1) must be run on log files, but our `atop.service` does not account for that.

Pinging the atop maintainer @7c6f434c.
