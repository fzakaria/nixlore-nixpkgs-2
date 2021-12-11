From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptography: 3.4.2 -> 36.0.0
Date: Sat, 11 Dec 2021 23:07:11 +0000
Message-ID: <150320.c991802084@nixpkgs.nixlore.dev>
In-Reply-To: <150320@nixpkgs.nixlore.dev>
References: <150320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150320#issuecomment-991802084
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How well is this tested? Last time you noticed that this breaks a few packages and we had to revert it: https://github.com/NixOS/nixpkgs/pull/140024#issuecomment-939403187

Hopefully the situation improved in the meantime but I wouldn't be surprised if there are some breakages left. My plan was to run a full nixpkgs-review on Python packages but unfortunately I didn't get around to it yet as it requires a lot of disk space (and time). Or someone monitors Hydra for regressions.
