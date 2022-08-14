From: "ethanabrooks" <ethanabrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numpy fails without black
Date: Sun, 14 Aug 2022 22:05:55 +0000
Message-ID: <186724.c1214457308@nixpkgs.nixlore.dev>
In-Reply-To: <186724@nixpkgs.nixlore.dev>
References: <186724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186724#issuecomment-1214457308
X-GitHub-Login: ethanabrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the false alarm here! The issue was that I was running `python3.10` when `numpy` was failing! Running `numpy` inside `python3.9` works :)
