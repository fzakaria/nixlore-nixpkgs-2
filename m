From: "Noir-" <Noir-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin fails to transcode due to dependency error in libpng16
Date: Thu, 27 Aug 2020 00:14:54 +0000
Message-ID: <96321.c681188077@nixpkgs.nixlore.dev>
In-Reply-To: <96321@nixpkgs.nixlore.dev>
References: <96321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96321#issuecomment-681188077
X-GitHub-Login: Noir-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some files where the error occurs:
1. Container avi, codec: Xvid MPEG-4, audio: mp3
2. Container mkv, codec: H264 MPEG-4-AVC (avc1), audio: ac3

But I think I also depends on the client whether it is transcoded or not. Maybe it helps with testing if you force transcoding. I'm using DLNA on a WebOS TV but it doesn't work with the web interface in Chromium as well. There was no such Issue with these files before I upgraded from 10.5.3 (I recently upgraded my NixOS from 19.09 to 20.03).
