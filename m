From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svp: init at 4.5.210-2
Date: Tue, 23 Jan 2024 09:26:00 +0000
Message-ID: <254332.r1838258842@nixpkgs.nixlore.dev>
In-Reply-To: <254332@nixpkgs.nixlore.dev>
References: <254332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254332#pullrequestreview-1838258842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't append -bin if they binary variant is the only available and instead set meta.sourceProvonenace.
