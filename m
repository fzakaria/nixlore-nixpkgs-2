From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzbar: fix for darwin
Date: Tue, 24 May 2022 18:21:40 +0000
Message-ID: <174175.c1136290628@nixpkgs.nixlore.dev>
In-Reply-To: <174175@nixpkgs.nixlore.dev>
References: <174175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174175#issuecomment-1136290628
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like qt is currently broken on aarch64-darwin, and it's apparently a dependency of zbar.
