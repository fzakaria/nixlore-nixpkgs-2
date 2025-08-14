From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb_3_10: init at 3.10.5.2
Date: Thu, 14 Aug 2025 21:23:12 +0000
Message-ID: <255012.c3189909509@nixpkgs.nixlore.dev>
In-Reply-To: <255012@nixpkgs.nixlore.dev>
References: <255012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255012#issuecomment-3189909509
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VlaDexa If the latest version builds with a supported version of GCC (13, 14, or 15), I’d be happy to review a PR packaging it. Note that since this PR was opened [in response to a request for versioned attributes](https://github.com/NixOS/nixpkgs/issues/254866), we’d probably want to introduce it with a version suffix, and dropping the current version should not get in the way of packaging the newer one.
