From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: do not set HARECACHE on the setup hook
Date: Fri, 19 Aug 2022 00:39:59 +0000
Message-ID: <186146.c1220112887@nixpkgs.nixlore.dev>
In-Reply-To: <186146@nixpkgs.nixlore.dev>
References: <186146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186146#issuecomment-1220112887
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and it needs to be fixed on a case by case basis.

The recommended way should be create via `mktemp -d` this directory.
