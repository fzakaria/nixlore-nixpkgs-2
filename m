From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: 0.2.24 -> 0.3.0
Date: Sun, 14 Feb 2021 09:16:50 +0000
Message-ID: <109681.c778750445@nixpkgs.nixlore.dev>
In-Reply-To: <109681@nixpkgs.nixlore.dev>
References: <109681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109681#issuecomment-778750445
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like removing the changes in #106050 (using an older version of Rust to build) causes the same panics until https://github.com/Spotifyd/spotifyd/issues/719 is resolved.
