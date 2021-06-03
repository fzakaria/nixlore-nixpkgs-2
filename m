From: "tcbravo" <tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] songrec: init at 0.1.8
Date: Thu, 03 Jun 2021 16:35:55 +0000
Message-ID: <125243.c854011782@nixpkgs.nixlore.dev>
In-Reply-To: <125243@nixpkgs.nixlore.dev>
References: <125243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125243#issuecomment-854011782
X-GitHub-Login: tcbravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello,
> 
> FYI, including `ffmpeg` in the package dependencies is suggested, if not a problem. Being able to call the external `ffmpeg` binary allows the GUI to decode more audio formats, when decoding from a file rather than from the device's microphone.

Thanks, I added a dependency on `ffmpeg` in the latest commit. I tested `songrec audio-file-to-recognized-song` and it works, at least with FLAC, MP3, and WAV.

Any other packaging suggestions?
