From: "eggert" <eggert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable SEEK_HOLE in coreutils 9.0
Date: Thu, 28 Oct 2021 08:18:12 +0000
Message-ID: <143208.c953610279@nixpkgs.nixlore.dev>
In-Reply-To: <143208@nixpkgs.nixlore.dev>
References: <143208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143208#issuecomment-953610279
X-GitHub-Login: eggert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that coreutils is falling victim to a kernel or file system bug of some sort. (Of course I could be wrong.) See [my recent comments in coreutils bug#51433](https://bugs.gnu.org/51433#11).
