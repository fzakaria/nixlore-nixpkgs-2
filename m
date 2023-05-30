From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Tue, 30 May 2023 03:04:24 +0000
Message-ID: <233301.c1567698099@nixpkgs.nixlore.dev>
In-Reply-To: <233301@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1567698099
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was absolutely the `gpm = null` which made `withGpm` useless without _also_ passing in `gpm` with the override.
Very confusing UX.
