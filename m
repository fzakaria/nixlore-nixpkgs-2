From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.evaluate: fix `evaluate-cli` and add as mainProgram
Date: Fri, 10 Mar 2023 04:40:25 +0000
Message-ID: <219874.c1463248452@nixpkgs.nixlore.dev>
In-Reply-To: <219874@nixpkgs.nixlore.dev>
References: <219874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219874#issuecomment-1463248452
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't replicate this error, but something seems really wrong with your closure -- python 3.10 and 3.11 are seemingly getting mixed, maybe the usual `nixpkgs-review` Python issues?
