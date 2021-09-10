From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Fri, 10 Sep 2021 01:06:35 +0000
Message-ID: <137186.c916552920@nixpkgs.nixlore.dev>
In-Reply-To: <137186@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#issuecomment-916552920
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next CI error looks to be about the patchedPackagedJSON. 
Perhaps one thing to try could be replacing it with a path ? (`"${patchedPackagedJSON}/package.json"`)
