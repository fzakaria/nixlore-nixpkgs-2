From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: process described in "building rpm deb with nixpkgs" doesn't work
Date: Tue, 18 Oct 2022 07:02:18 +0000
Message-ID: <195143.c1281903579@nixpkgs.nixlore.dev>
In-Reply-To: <195143@nixpkgs.nixlore.dev>
References: <195143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195143#issuecomment-1281903579
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `diskImageFormat = "qcow2";` to your `debBuild` arguments.
