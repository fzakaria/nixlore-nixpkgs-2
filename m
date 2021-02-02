From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Tue, 02 Feb 2021 09:43:59 +0000
Message-ID: <111330.c771507234@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#issuecomment-771507234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are only four (families of) packages left that depend on some version of Libav:
- [ ] clickshare-csc1
- [x] signumone-ks
- [ ] vdr-markad and vdr-xineliboutput
- [x] zulu

Signumone-ks as well as zulu depend on both FFmpeg and Libav. I would guess we can just remove the latter.
