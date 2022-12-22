From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.26.2 -> 0.26.5
Date: Thu, 22 Dec 2022 15:02:54 +0000
Message-ID: <194543.c1362944018@nixpkgs.nixlore.dev>
In-Reply-To: <194543@nixpkgs.nixlore.dev>
References: <194543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194543#issuecomment-1362944018
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what happened/changed. Somehow an update between d8dd3db67cd1b46a22807f81882bccba51f7be6a and a7428fc296233233e94ac3e87faa485f6061e19f fixed `0.26.2`. So, merging this PR is less pressing. I tried `git bisect`ing and couldn't reproduce the failure I'd been having for a couple of days and nothing in the `kitty` derivation seems to have changed. I'm stumped.
