From: "NoraCodes" <NoraCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin cannot stream data since 22.05
Date: Wed, 14 Feb 2024 05:25:15 +0000
Message-ID: <178123.c1943104295@nixpkgs.nixlore.dev>
In-Reply-To: <178123@nixpkgs.nixlore.dev>
References: <178123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178123#issuecomment-1943104295
X-GitHub-Login: NoraCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, if you find yourself affected by this:

```
$ readlink $(which ffmpeg)
/nix/store/whatever/bin/ffmpeg
$ sudo nano /var/lib/jellyfin/config/encoding.xml
```

And replace the EncoderAppPathDisplay with the discovered `ffmpeg` path, as above.
