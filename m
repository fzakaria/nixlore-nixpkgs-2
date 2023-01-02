From: "fusion2004" <fusion2004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add libopenmpt
Date: Mon, 02 Jan 2023 13:38:15 +0000
Message-ID: <208673.c1368955139@nixpkgs.nixlore.dev>
In-Reply-To: <208673@nixpkgs.nixlore.dev>
References: <208673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208673#issuecomment-1368955139
X-GitHub-Login: fusion2004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest way is to test it with ffprobe on tracker module files:

.it files like [Beyond The Network](http://modarchive.org/index.php?request=view_by_moduleid&query=156184) will say their format is `libopenmpt` whereas before they would be format `libmodplug`.

.mo3 files like [Bejeweled 3 Suite](http://modarchive.org/index.php?request=view_by_moduleid&query=179344) will also say their format is `libopenmpt` whereas before they would fail to be decoded/demuxed, as they are not supported by libmodplug.
