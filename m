From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Tue, 04 Jan 2022 05:47:48 +0000
Message-ID: <150618.c1004543997@nixpkgs.nixlore.dev>
In-Reply-To: <150618@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#issuecomment-1004543997
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`1.16.1` builds fine.

The stuck test is this: https://github.com/janet-lang/janet/blob/1c937ad960d3319f7dad6a534046e2f7f4aaca6c/test/suite0009.janet#L178-L184

The official binary distribution runs the test without errors.
