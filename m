From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hjson: fix wrapper
Date: Sun, 29 Nov 2020 21:22:16 +0000
Message-ID: <105398.c735455718@nixpkgs.nixlore.dev>
In-Reply-To: <105398@nixpkgs.nixlore.dev>
References: <105398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105398#issuecomment-735455718
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, `bin/hjson` just contains `python -m hjson.tool "$@"`, so we're wrapping a shell program really. Maybe this would be better as a pythonApp?
