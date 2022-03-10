From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk: Segfault when visiting specific page (possibly related to GStreamer)
Date: Thu, 10 Mar 2022 13:42:41 +0000
Message-ID: <163530.c1064077816@nixpkgs.nixlore.dev>
In-Reply-To: <163530@nixpkgs.nixlore.dev>
References: <163530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163530#issuecomment-1064077816
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to the friendly people over in #webkitgtk, this could be related to GStreamer ticket [233230](https://bugs.webkit.org/show_bug.cgi?id=233230). If so, the issue should disappear once a more recent version of GStreamer is included with WebKitGTK upstream.
