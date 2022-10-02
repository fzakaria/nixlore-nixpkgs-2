From: "brendanreis" <brendanreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exact-audio-copy: init at 1.6.0
Date: Sun, 02 Oct 2022 12:08:51 +0000
Message-ID: <194019.c1264627859@nixpkgs.nixlore.dev>
In-Reply-To: <194019@nixpkgs.nixlore.dev>
References: <194019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194019#issuecomment-1264627859
X-GitHub-Login: brendanreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > "The Microsoft Expression Encoder 4 could not be found on your computer! Please make sure that you have at least Expression Encoder 4 installed!"
> 
> occurs when selecting WMA, haven't tested its functionality since I don't have a CD drive, but other than that looks fine.

Do you mean when selecting WMA as the encoder under Compression Options > External Compression, or something else? I'm not sure about any of the "built-in" encoders, but I can confirm that setting that to "User Defined Encoder" and pointing it at the FLAC.exe I downloaded separately works. I did a test rip and encountered no issues.
