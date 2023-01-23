From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dulwich: 0.20.50 -> 0.21.0
Date: Mon, 23 Jan 2023 13:39:39 +0000
Message-ID: <211221.c1400364231@nixpkgs.nixlore.dev>
In-Reply-To: <211221@nixpkgs.nixlore.dev>
References: <211221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211221#issuecomment-1400364231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke poetry, which pins dulwich to `^0.20.46`, which should have been visible from the two nixpkgs-reviews.
