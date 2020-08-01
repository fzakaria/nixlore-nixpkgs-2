From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Mesa drivers break with patchelf 0.11
Date: Sat, 01 Aug 2020 11:03:51 +0000
Message-ID: <91145.c667514082@nixpkgs.nixlore.dev>
In-Reply-To: <91145@nixpkgs.nixlore.dev>
References: <91145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-667514082
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, [the stacktrace above](https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-647463264) is from iris, but we don't build mesa with the bad patchelf version (for more than a month now), so it shouldn't be happening anymore.
