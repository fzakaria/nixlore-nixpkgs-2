From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transgui error message with Transmission 3.0 server - Duplicate object member: "status"
Date: Sun, 08 Nov 2020 23:20:02 +0000
Message-ID: <97430.c723681440@nixpkgs.nixlore.dev>
In-Reply-To: <97430@nixpkgs.nixlore.dev>
References: <97430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97430#issuecomment-723681440
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The daemon's rpc changes between v2 and v3 don't seem to end with just this patch so unless upstream reviews it, I don't feel it's worth risking data loss when the webgui is already served by the daemon.

Having said that, I won't object to a pull request for the patch that also replaces me as the maintainer.
