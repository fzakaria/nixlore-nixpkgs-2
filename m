From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Tue, 02 May 2023 09:47:14 +0000
Message-ID: <229281.c1531185261@nixpkgs.nixlore.dev>
In-Reply-To: <229281@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#issuecomment-1531185261
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally was working on a custom build of it's version of the godot engine, but I haven't been able to get it to compile correctly as of yet. There are a number of scripts that download additional extensions via a text file from another repo - I think it was 5/6 other repos I had to pull in with patches to a few of the scripts. Ultimately I wasn't able to get the full process working and I had spent far too much time on it.

Can't use a binary of the engine directly as the author only has `latest` binaries available. If they upload a new version it'll just break the build as the binary will of course have a different sha256. I'm not even too sure this binary version of the engine has followed the same process the instructions stated - I opened up an issue a few weeks back but haven't had a response.

I have been able to get a version of `vpuppr` working via compiling from this custom game-engine binary, but I thought the better option of which binary to rely on would be the one which has version numbers in all its URLs so more likely to not have issues down the line.

In the future - it looks like they're porting to Godot 4. Maybe this version of the engine will make it more easily compileable.
