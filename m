From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Thu, 14 Apr 2022 06:49:48 +0000
Message-ID: <167025.c1098768064@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1098768064
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need to do something about sway 1.7 and https://github.com/electron/electron/issues/32487. If that doesn't get merged in electron till 22.05, I propose adding a separate derivation for sway 1.6 and defaulting to it.
