From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bkcrack: init at 1.5.0
Date: Sat, 12 Nov 2022 20:32:28 +0000
Message-ID: <200762.r1178160608@nixpkgs.nixlore.dev>
In-Reply-To: <200762@nixpkgs.nixlore.dev>
References: <200762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200762#pullrequestreview-1178160608
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with nix-review. Builds and runs fine but I noticed this:
```
bkcrack --help
bkcrack 1.5.0 - 1980-01-01
```
Does upstream specifically set the date to 1980? or is this a build issue?
