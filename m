From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.1.1 -> 5.2.1
Date: Tue, 27 Dec 2022 21:20:52 +0000
Message-ID: <207478.c1366187318@nixpkgs.nixlore.dev>
In-Reply-To: <207478@nixpkgs.nixlore.dev>
References: <207478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207478#issuecomment-1366187318
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure seems to be related to this change in gawk: https://git.savannah.gnu.org/cgit/gawk.git/tree/README_d/README.macosx?h=gawk-5.2.1#n1

Conditionally adding `--disable-pma` to `configureFlags` made the build complete for me on aarch64-darwin.
