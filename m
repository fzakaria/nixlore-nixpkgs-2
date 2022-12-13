From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.8 -> 252.1
Date: Tue, 13 Dec 2022 13:50:07 +0000
Message-ID: <201558.c1348603263@nixpkgs.nixlore.dev>
In-Reply-To: <201558@nixpkgs.nixlore.dev>
References: <201558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201558#issuecomment-1348603263
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, this bump breaks systemd-boot on (some?) Intel Macbooks due to https://github.com/systemd/systemd/issues/25363, fixed in https://github.com/systemd/systemd/commit/af7ef648cddeb96da525de2410565d166f75cc96, backported as https://github.com/systemd/systemd-stable/commit/c8c5b79fb6d79f86471d4396c6f8ac9eb965ccd0 (v252.2+).
