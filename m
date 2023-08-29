From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 2.1.61 -> 2.1.65
Date: Tue, 29 Aug 2023 12:34:46 +0000
Message-ID: <229480.c1697359035@nixpkgs.nixlore.dev>
In-Reply-To: <229480@nixpkgs.nixlore.dev>
References: <229480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229480#issuecomment-1697359035
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anki builds on Darwin but crashes on startup. Could you set `meta.broken = stdenv.isDarwin`?
