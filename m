From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Mon, 24 Jul 2023 09:37:00 +0000
Message-ID: <244648.r1542157106@nixpkgs.nixlore.dev>
In-Reply-To: <244648@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#pullrequestreview-1542157106
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the hook do any automatic patching? If not, should it even be a hook? And if it does, how do we make sure libSystem nor any of its dependencies get patched in?
