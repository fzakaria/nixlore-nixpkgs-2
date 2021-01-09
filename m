From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TabFS: Mount your Browser Tabs as a Filesystem
Date: Sat, 09 Jan 2021 19:42:46 +0000
Message-ID: <108154.c757357247@nixpkgs.nixlore.dev>
In-Reply-To: <108154@nixpkgs.nixlore.dev>
References: <108154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108154#issuecomment-757357247
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package tabfs as a kind of exercise, because I'm still learning best practices.
However what I ended up with is far from complete. It installs the tabfs tool and a manifest for Firefox, but as there seems to be no non-cumbersome way to install the extension itself or create the manifest for chrome (without the extension id), I wasn't sure how to proceed. I'm just posting this here in case it saves some work for you or someone else to try.

https://gist.github.com/tu-maurice/433e233b0b0fd3b1a90b27199269a301
