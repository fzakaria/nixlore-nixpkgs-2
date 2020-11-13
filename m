From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: init at 3.10a1
Date: Fri, 13 Nov 2020 00:51:49 +0000
Message-ID: <100384.c726434626@nixpkgs.nixlore.dev>
In-Reply-To: <100384@nixpkgs.nixlore.dev>
References: <100384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100384#issuecomment-726434626
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for python, or any tool really, you should always pin something "up until" the next breaking change. python has breaking changes between minor versions, so getting the latest isn't what you want.

Really the issue is with nix-env's trying to imply desired behavior.
