From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.2.4
Date: Mon, 06 Feb 2023 11:14:00 +0000
Message-ID: <214869.r1284981336@nixpkgs.nixlore.dev>
In-Reply-To: <214869@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869#pullrequestreview-1284981336
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a viable alternative to `nodePackages.tailwind-css`, although that package is a bit more customizable, and is a bit smaller if you're already using something from `nodePackages`.

Maybe this should be `tailwindcss-bin` to hint that this isn't just an alias for the other?
