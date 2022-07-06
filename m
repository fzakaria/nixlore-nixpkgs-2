From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-downloader: init at 2.4.0
Date: Wed, 06 Jul 2022 00:19:52 +0000
Message-ID: <179851.r1029337419@nixpkgs.nixlore.dev>
In-Reply-To: <179851@nixpkgs.nixlore.dev>
References: <179851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179851#pullrequestreview-1029337419
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work on darwin. No window shows up and no messages are shown. Could be worth explicitly marking it as broken on `isDarwin` until someone can debug it.
Seems to be supported in general https://github.com/mhogomchungu/media-downloader/blob/386122552f58817d6e08de60db9b579569bd9bcc/src/utility.cpp#L109 and compiles successfully
