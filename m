From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `-iframework` wrongly passed to certain targets of GCC on Darwin host
Date: Wed, 23 Oct 2024 02:53:44 +0000
Message-ID: <257258.c2430721214@nixpkgs.nixlore.dev>
In-Reply-To: <257258@nixpkgs.nixlore.dev>
References: <257258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257258#issuecomment-2430721214
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still relevant. Similar issues (some same cause, some with different cause):

- https://github.com/NixOS/nixpkgs/issues/339245
- https://github.com/NixOS/nixpkgs/issues/283466 (User spliced in the `pkgsCross` by hand, so user error but same symptom)
- https://github.com/NixOS/nixpkgs/issues/248206 (same as above)
- https://github.com/NixOS/nixpkgs/issues/48205 (same as above)
