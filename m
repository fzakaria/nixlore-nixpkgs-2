From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.1.1 -> 4.2.0
Date: Sun, 16 Apr 2023 20:17:15 +0000
Message-ID: <226512.c1510476637@nixpkgs.nixlore.dev>
In-Reply-To: <226512@nixpkgs.nixlore.dev>
References: <226512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226512#issuecomment-1510476637
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems upstream has updated to electron 24, should we get that into nixpkgs and use it, or is electron 23 fine?

Electron 24 is in master but i don't think it's in unstable yet. If i update this PR to electron 24 I don't think I would be able to build and test it, since master doesn't have a cache and i can't build for that long. 

Please correct me if I got something wrong..
