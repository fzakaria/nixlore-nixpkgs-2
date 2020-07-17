From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: depends on broken gst-plugins-base
Date: Fri, 17 Jul 2020 18:56:01 +0000
Message-ID: <93174.c660284068@nixpkgs.nixlore.dev>
In-Reply-To: <93174@nixpkgs.nixlore.dev>
References: <93174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93174#issuecomment-660284068
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to depend on gstreamer 1.x and 0.10.x. From the looks of it, it has had these dependencies since it was initialized in  #41762 by @tilpner. That code was moved around and improved a whole bunch, but these dependencies seem to have stayed the same.
