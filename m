From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: 6.1.2 -> 6.1.3
Date: Thu, 02 Jun 2022 15:13:05 +0000
Message-ID: <175955.r993709900@nixpkgs.nixlore.dev>
In-Reply-To: <175955@nixpkgs.nixlore.dev>
References: <175955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175955#pullrequestreview-993709900
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- [x] ~~Could you split the changes into two commits? (one updating the package, and another for adding yourself as maintainer).~~
- [x] ~~I think `cargoDeps.sha256` also needs to be updated. (I tried putting a dummy hash, and it asked for: `sha256 = "sha256-NL4rzP9ljhdBtcJOGq759dNnzg2jANhZzMvpez+CbpM=";` instead of the current one.~~
- [x] ~~This might deserve a backport to stable since this release contains a security fix. (Either just the patch or the whole release).~~
