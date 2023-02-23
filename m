From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: skip system() test when not in a sandbox
Date: Thu, 23 Feb 2023 04:48:37 +0000
Message-ID: <216342.r1310601589@nixpkgs.nixlore.dev>
In-Reply-To: <216342@nixpkgs.nixlore.dev>
References: <216342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216342#pullrequestreview-1310601589
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for taking this up!

I was able to verify that your `preBuild` script correctly detects whether or not the sandbox is enabled.

However, unfortunately I don't seem to be able to reproduce the issue I filed in https://github.com/NixOS/nixpkgs/issues/164754 anymore... it was almost a year ago and my system is very different now.  Are you able to reproduce the problem (#164754) that this fixes?
