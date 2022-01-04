From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hevm: unbreak on aarch64-linux
Date: Tue, 04 Jan 2022 01:12:09 +0000
Message-ID: <153344.c1004459960@nixpkgs.nixlore.dev>
In-Reply-To: <153344@nixpkgs.nixlore.dev>
References: <153344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153344#issuecomment-1004459960
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like ofborg timed out on aarch64-linux before fully finishing the build of hevm and sbv, but it made it far enough that it appears to be working.  Thanks!

I cherry-picked this as 44a74d1b8f7 in https://github.com/NixOS/nixpkgs/pull/152408.
