From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Thu, 07 Sep 2023 10:11:10 +0000
Message-ID: <253561.c1709883872@nixpkgs.nixlore.dev>
In-Reply-To: <253561@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#issuecomment-1709883872
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes nice I've tested it as you did without the `buildFlags = "install";` part and it works, good. But strange that your cleanup didn't work in `postFixup` ... I will try to do it too.

I'm just unsure, should we keep anything from the `$out/include` directory ? To me it just looks like some source code which got copied for some reason, just like the `$out/lib` is garbage.
