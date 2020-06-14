From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: Patch rpath to find libudev, which is part of systemd.
Date: Sun, 14 Jun 2020 07:08:44 +0000
Message-ID: <90275.r430193591@nixpkgs.nixlore.dev>
In-Reply-To: <90275@nixpkgs.nixlore.dev>
References: <90275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90275#pullrequestreview-430193591
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Note for future readers: Firefox set `LD_LIBRARY_PATH` in the wrapper. https://github.com/NixOS/nixpkgs/pull/42547

Reviewed-by: taku0 <taku0@users.noreply.github.com>
