From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_full: turn into alias
Date: Sun, 20 Nov 2022 20:49:50 +0000
Message-ID: <201709.c1321239702@nixpkgs.nixlore.dev>
In-Reply-To: <201709@nixpkgs.nixlore.dev>
References: <201709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201709#issuecomment-1321239702
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have plans for how we'll handle the deprecation of the alias? It probably should go through a `warning` phase before going directly to a throw. This is a load bearing package for a lot of users.
