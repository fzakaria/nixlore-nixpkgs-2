From: "liperium" <liperium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot 4 Mono Build
Date: Tue, 24 Oct 2023 13:18:23 +0000
Message-ID: <255986.c1777189363@nixpkgs.nixlore.dev>
In-Reply-To: <255986@nixpkgs.nixlore.dev>
References: <255986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255986#issuecomment-1777189363
X-GitHub-Login: liperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just took a peek at the godot3/mono build. It seems that they actually build it from scratch, they don't just pull it from github. I wonder if we'd need to do something similair.

(Unrelated, but I really think the name formatting of godot4 in the nixpkgs should follow the same naming as godot3(-mono))

I just checked the two zips ( 3-mono and 4-mono ) and they have the same architecture. So my guess would be that we need to copy the godot3-mono way of doing things here. I'm not really a big C# person. But if I have more time I'll copy the godot3-mono directory and try to make it for godot4. But I feel like there are a lot of things to change considering from 3->4 a lot of the engine changed.
