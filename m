From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Fuzzel-1.7.0
Date: Tue, 29 Mar 2022 10:35:17 +0000
Message-ID: <166121.c1081707931@nixpkgs.nixlore.dev>
In-Reply-To: <166121@nixpkgs.nixlore.dev>
References: <166121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166121#issuecomment-1081707931
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running a quick `git bisect` on nixpkgs, this is the first bad commit 5003674a9fc1b22f3f58c6196995860d8b2c9409. Which was merge in #160343

There is already an open issue upstream about this https://gitlab.gnome.org/GNOME/librsvg/-/issues/856.
