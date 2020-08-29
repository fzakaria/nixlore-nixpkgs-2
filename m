From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python: kombu: 4.6.11 -> 5.0.0"
Date: Sat, 29 Aug 2020 14:29:16 +0000
Message-ID: <96612.c683298540@nixpkgs.nixlore.dev>
In-Reply-To: <96612@nixpkgs.nixlore.dev>
References: <96612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96612#issuecomment-683298540
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kombu isn't used anywhere except for celery, so this revert shouldn't break anything.
