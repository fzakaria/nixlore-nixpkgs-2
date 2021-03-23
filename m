From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Fix regression on ARM+static when enabling hardening
Date: Tue, 23 Mar 2021 02:48:15 +0000
Message-ID: <115363.c804542051@nixpkgs.nixlore.dev>
In-Reply-To: <115363@nixpkgs.nixlore.dev>
References: <115363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115363#issuecomment-804542051
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I did not test non-static musl. Only static+musl (because static+musl is our pkgsStatic).
