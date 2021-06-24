From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: 0.6.1 -> 0.6.3
Date: Thu, 24 Jun 2021 09:28:37 +0000
Message-ID: <127797.c867487174@nixpkgs.nixlore.dev>
In-Reply-To: <127797@nixpkgs.nixlore.dev>
References: <127797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127797#issuecomment-867487174
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has been on my todo list for a bit but I've been a bit snowed under at work, thank you for getting round to it.

In regards to using ` { python3, ... }` as an argument and using `python3.pkgs`, I was specifically advised by @jonringer to not do that, and I'm a bit alarmed that you changed it back just for bumping the version number. Read the original PR for some more context: https://github.com/NixOS/nixpkgs/pull/122315
