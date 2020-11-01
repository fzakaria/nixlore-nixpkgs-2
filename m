From: "evax" <evax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuescan: 9.7.35 -> 9.7.37
Date: Sun, 01 Nov 2020 10:57:37 +0000
Message-ID: <102343.c720069816@nixpkgs.nixlore.dev>
In-Reply-To: <102343@nixpkgs.nixlore.dev>
References: <102343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102343#issuecomment-720069816
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minor versions are released in place, using the same file name, so this will break on every new minor release. Is there a standard way to deal with this in nixpkgs? Could we cache the binaries somewhere?
