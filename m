From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Mon, 29 Mar 2021 20:08:51 +0000
Message-ID: <115368.c809677577@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-809677577
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know either, though *dolphin* seems to be able to fall back properly, and ends up looking through breeze *too*. It first looks through all of *hicolor*, for a given name, *then* falls back to *breeze* when it cannot find the icon name.

Though, as I'm starting to suspect more and more, it sounds like an upstream issue.
