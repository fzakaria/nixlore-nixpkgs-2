From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tornado: 5.1 -> 6.0.4
Date: Sun, 21 Jun 2020 01:49:15 +0000
Message-ID: <91201.r434463869@nixpkgs.nixlore.dev>
In-Reply-To: <91201@nixpkgs.nixlore.dev>
References: <91201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91201#pullrequestreview-434463869
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for a more graceful upgrade, maybe we would introduce `tornado_6` first, and slowly convert the packages over to that.

This would also cause 0 rebuilds
