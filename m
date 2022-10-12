From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.gateway: init at 223.6160.27
Date: Wed, 12 Oct 2022 16:24:53 +0000
Message-ID: <195132.r1139389692@nixpkgs.nixlore.dev>
In-Reply-To: <195132@nixpkgs.nixlore.dev>
References: <195132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195132#pullrequestreview-1139389692
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it out using IDEA Community against a VM via ssh, I got it to compile a simple Java hello world.

The IDE does throw a lot of exceptions though ([example](https://gist.github.com/raphaelr/81cb36e561d01825f88ad93601415edf), shows up as a red notification in the bottom right), I don't know if this is our fault for using a bad JDK or an upstream problem.
