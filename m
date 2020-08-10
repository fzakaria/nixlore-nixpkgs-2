From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin: 79.0b7 -> 80.0b5
Date: Mon, 10 Aug 2020 10:02:18 +0000
Message-ID: <95023.r464099860@nixpkgs.nixlore.dev>
In-Reply-To: <95023@nixpkgs.nixlore.dev>
References: <95023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95023#pullrequestreview-464099860
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've just tested this and VAAPI decoding doesn't work for me.

For VAAPI to work correctly `libva` needs to be added to `libPath` and `ffmpeg_3` needs to be changed to `ffmpeg_4`.

These changes are also mentioned in https://github.com/NixOS/nixpkgs/pull/81917
