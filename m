From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 17:34:55 +0000
Message-ID: <122201.c835440589@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835440589
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth: Hydra jobset: https://headcounter.org/hydra/jobset/aszlig/nixos-tests

That doesn't quite align with the goal of fixing the `driver` only. Problems in the `driver` will be masked by normal failed tests. I don't think that's a valid excuse for us to break those script builds.
