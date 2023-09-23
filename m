From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Sat, 23 Sep 2023 22:33:45 +0000
Message-ID: <256009.r1640951790@nixpkgs.nixlore.dev>
In-Reply-To: <256009@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#pullrequestreview-1640951790
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe we can do this cleaner and better.
Let's move all the building logic to the main file, whereas the app will be just a thin wrapper.

(For the sake of test, do not force-push this yet.)
