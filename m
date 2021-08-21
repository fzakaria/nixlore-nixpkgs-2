From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento4: 1.6.0-638 -> 1.6.0-639
Date: Sat, 21 Aug 2021 20:39:18 +0000
Message-ID: <134970.r735520191@nixpkgs.nixlore.dev>
In-Reply-To: <134970@nixpkgs.nixlore.dev>
References: <134970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134970#pullrequestreview-735520191
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```
~ /nix/store/i8i0dnfwsv3p6h0fia4g42qmczhifady-bento4-1.6.0-639/bin/mp4decrypt 
MP4 Decrypter - Version 1.4
(Bento4 Version 1.6.0.0)
(c) 2002-2015 Axiomatic Systems, LLC

usage: mp4decrypt [options] <input> <output>
Options are:
  --show-progress : show progress details
  --key <id>:<k>
      <id> is either a track ID in decimal or a 128-bit KID in hex,
      <k> is a 128-bit key in hex
      (several --key options can be used, one for each track or KID)
      note: for dcf files, use 1 as the track index
      note: for Marlin IPMP/ACGK, use 0 as the track ID
      note: KIDs are only applicable to some encryption methods like MPEG-CENC
  --fragments-info <filename>
      Decrypt the fragments read from <input>, with track info read
      from <filename>.
```

Reviewed-by: makefu <makefu@users.noreply.github.com>
