From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 1.21.5 -> 1.23.1
Date: Fri, 04 Mar 2022 22:51:56 +0000
Message-ID: <156578.c1059587921@nixpkgs.nixlore.dev>
In-Reply-To: <156578@nixpkgs.nixlore.dev>
References: <156578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156578#issuecomment-1059587921
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's looking like this is some sort of heap corruption. Which is painful to debug because it only throws errors when things are deallocated, long after the culprit has finished executing.
