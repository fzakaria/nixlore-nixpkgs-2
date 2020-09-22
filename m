From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: Add python unrardll
Date: Tue, 22 Sep 2020 12:09:11 +0000
Message-ID: <98430.c696679584@nixpkgs.nixlore.dev>
In-Reply-To: <98430@nixpkgs.nixlore.dev>
References: <98430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98430#issuecomment-696679584
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it's maybe not useful to change the license type to unfreeRedistributable as the unrar package is now a dependency

The license is already an if-then-else.  This is also the reason unrar support is disabled by default.  IIRC there was also a free unrar library that we could use.
