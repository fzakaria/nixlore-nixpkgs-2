From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang uses incorrect target triple when building IR/bitcode
Date: Fri, 11 Oct 2024 14:50:15 +0000
Message-ID: <259386.c2407578547@nixpkgs.nixlore.dev>
In-Reply-To: <259386@nixpkgs.nixlore.dev>
References: <259386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259386#issuecomment-2407578547
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try reproducing this based on @aykevl's list of commands for reproducing it. If it turns out this doesn't emit the wrong triple then I'll close it. And that theoretical about CC wrapper is true, it does check if the target is specified.
