From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 23.06 -> 23.07
Date: Sun, 27 Aug 2023 17:29:04 +0000
Message-ID: <251135.c1694720817@nixpkgs.nixlore.dev>
In-Reply-To: <251135@nixpkgs.nixlore.dev>
References: <251135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251135#issuecomment-1694720817
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just noticed the output from the bin is still saying 23.06, not sure if that's just an upstream issue.
> 
> ```
> ./results/mediainfo/bin/mediainfo --version
> MediaInfo Command line,
> MediaInfoLib - v23.06
> ```

`mediainfo` needs to be updated after `libmediainfo`
https://github.com/NixOS/nixpkgs/pull/251817
