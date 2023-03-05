From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] harfbuzz: add patch for CVE-2023-25193
Date: Sun, 05 Mar 2023 13:04:02 +0000
Message-ID: <216513.c1455086373@nixpkgs.nixlore.dev>
In-Reply-To: <216513@nixpkgs.nixlore.dev>
References: <216513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216513#issuecomment-1455086373
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was rendered using `magick -background lightblue -fill blue -pointsize 48 -font ~/tmp/NotoSansDuployan-v3.001/NotoSansDuployan/hinted/otf/NotoSansDuployan-Regular.otf pango:@/home/xxx/tmp/harfbuzz-problematic.utf8 foo.png`

The only way it could not be 3.001 is if imagemagick were ignoring my font argument.
