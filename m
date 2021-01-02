From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: O(n^2) complexity in kde-frameworks/extra-cmake-modules/setup-hook.sh
Date: Sat, 02 Jan 2021 12:42:57 +0000
Message-ID: <99308.c753469327@nixpkgs.nixlore.dev>
In-Reply-To: <99308@nixpkgs.nixlore.dev>
References: <99308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99308#issuecomment-753469327
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also need to do this in the `qtbase` setup hook for paths seen by `qmake`.
