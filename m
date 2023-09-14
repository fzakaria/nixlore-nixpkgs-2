From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: build from source
Date: Thu, 14 Sep 2023 01:54:51 +0000
Message-ID: <254423.r1625630833@nixpkgs.nixlore.dev>
In-Reply-To: <254423@nixpkgs.nixlore.dev>
References: <254423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254423#pullrequestreview-1625630833
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fantastic work, really looking forward to this being merged! I’ve done:

- A cursory review (in particular, mostly skipped the update script); caveat being I don’t have a ton of context on the Chromium build process; none of my comments should be considered blocking in any way
- Built on electron-src.electron_25 on x86_64-linux
- Temporarily changed bitwarden to use electron_25, built, and done basic testing—everything seemed good
