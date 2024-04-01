From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD AMF(AMD Media Framework)
Date: Mon, 01 Apr 2024 21:02:48 +0000
Message-ID: <204502.c2030549308@nixpkgs.nixlore.dev>
In-Reply-To: <204502@nixpkgs.nixlore.dev>
References: <204502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204502#issuecomment-2030549308
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work. I did you ffmpeg examples and got the following error: 

```
[av1_amf @ 0x142db00] DLL libamfrt64.so.1 failed to open
[vost#0:0/av1_amf @ 0x142d380] Error while opening encoder - maybe incorrect parameters such as bit_rate, rate, width or height.
Error while filtering: Unknown error occurred
[out#0/mp4 @ 0x14228c0] Nothing was written into output file, because at least one of its streams received no packets.
frame=    0 fps=0.0 q=0.0 Lsize=       0kB time=N/A bitrate=N/A speed=N/A    
```

Builting worked without any issues.
