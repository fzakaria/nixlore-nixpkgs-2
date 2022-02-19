From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mpv` is missing features on Darwin
Date: Sat, 19 Feb 2022 23:07:48 +0000
Message-ID: <160828.c1046121332@nixpkgs.nixlore.dev>
In-Reply-To: <160828@nixpkgs.nixlore.dev>
References: <160828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160828#issuecomment-1046121332
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because we use the deprecated cocoa backend, because we don't have swift: #37473
