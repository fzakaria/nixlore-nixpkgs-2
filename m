From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-desktopitem: refactoring, documentation and improvement
Date: Wed, 14 Oct 2020 00:58:25 +0000
Message-ID: <91790.c708090205@nixpkgs.nixlore.dev>
In-Reply-To: <91790@nixpkgs.nixlore.dev>
References: <91790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91790#issuecomment-708090205
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, now that I think about it: With the `true` instead of `"true"` change we might actually be introducing type errors. We need to find them and fix them in affected packages.
