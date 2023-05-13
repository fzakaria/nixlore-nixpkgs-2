From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Sat, 13 May 2023 20:57:31 +0000
Message-ID: <227803.c1546748361@nixpkgs.nixlore.dev>
In-Reply-To: <227803@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#issuecomment-1546748361
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rebased against the latest master, since it was diverging in a non-working way. I'd consider this PR prerequisite for #225503 (mostly because of the new sed code that scans the content of `runfiles`, but also for reducing the need for wrapping and/or patching the scripts).
