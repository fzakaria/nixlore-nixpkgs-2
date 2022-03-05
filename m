From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] geckodriver: 0.29.1 -> 0.30.0
Date: Sat, 05 Mar 2022 13:53:42 +0000
Message-ID: <162412.r900974276@nixpkgs.nixlore.dev>
In-Reply-To: <162412@nixpkgs.nixlore.dev>
References: <162412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162412#pullrequestreview-900974276
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 162412` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.robotframework-selenium2library
- python38Packages.robotframework-seleniumlibrary
- python39Packages.robotframework-selenium2library
- python39Packages.robotframework-seleniumlibrary

  5 packages built:

- geckodriver
- python38Packages.selenium
- python38Packages.splinter
- python39Packages.selenium
- python39Packages.splinter

No new breakage, everything that is failing is already failing on Hydra currently with
`ERROR: No matching distribution found for robotframework-pythonlibcore>=2.1.0`

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
