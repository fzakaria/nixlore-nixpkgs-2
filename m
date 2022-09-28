From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove outdated protobuf versions
Date: Wed, 28 Sep 2022 17:51:17 +0000
Message-ID: <193370.c1261260781@nixpkgs.nixlore.dev>
In-Reply-To: <193370@nixpkgs.nixlore.dev>
References: <193370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193370#issuecomment-1261260781
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ghidra upstream is still using 3.17.3: https://github.com/NationalSecurityAgency/ghidra/blob/c51183f1a262c80d45aac48d4f3343c67b6bd41a/Ghidra/Debug/Debugger-gadp/build.gradle#L36

They've been planning to update for a good while now... https://github.com/NationalSecurityAgency/ghidra/pull/4415#issuecomment-1198321500

I'm not sure what's the hold up on their end. We may be able to update on our end without waiting for upstream.
