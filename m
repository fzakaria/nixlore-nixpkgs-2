From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release: allow nodejs 16 and openssl 1.1 to be cached on Hydra temporarily
Date: Sun, 21 May 2023 13:57:52 +0000
Message-ID: <233024.c1556187082@nixpkgs.nixlore.dev>
In-Reply-To: <233024@nixpkgs.nixlore.dev>
References: <233024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233024#issuecomment-1556187082
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the current feedback and time constraints, with @mweinelt, we decided to go for this proposal instead of #233028.

This can be revisited when things calm down and we get a better view of where we want to go regarding the "block list" and solutions to avoid building transitively blocked things.
