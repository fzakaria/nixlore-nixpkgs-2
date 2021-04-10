From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musescore opens .zip instead of Ark
Date: Sat, 10 Apr 2021 18:44:27 +0000
Message-ID: <118916.c817185822@nixpkgs.nixlore.dev>
In-Reply-To: <118916@nixpkgs.nixlore.dev>
References: <118916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118916#issuecomment-817185822
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`share/applications/mscore.desktop` doesn't mention `application/zip`:
```
MimeType=application/x-musescore;application/x-musescore+xml;application/vnd.recordare.musicxml;application/vnd.recordare.musicxml+xml;audio/midi;application/x-bww;application/x-biab;application/x-capella;audio/x-gtp;application/x-musedata;application/x-overture;audio/x-ptb;application/x-sf2;application/x-sf3;
```
What does `file -Lb --mime-type file-youre-trying-to-open.zip` say?
