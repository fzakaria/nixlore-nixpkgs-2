From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beebeep: init at 5.8.4
Date: Thu, 02 Feb 2023 08:16:07 +0000
Message-ID: <214118.c1413316284@nixpkgs.nixlore.dev>
In-Reply-To: <214118@nixpkgs.nixlore.dev>
References: <214118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214118#issuecomment-1413316284
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to fix the binary not being wrapped correctly.
The issue was in the `wrapQtAppsHook` that expected it to be at `$out/bin`.
