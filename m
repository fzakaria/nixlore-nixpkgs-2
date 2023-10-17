From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang -std=c++11 does not find C++ headers
Date: Tue, 17 Oct 2023 11:32:59 +0000
Message-ID: <256360.c1766227594@nixpkgs.nixlore.dev>
In-Reply-To: <256360@nixpkgs.nixlore.dev>
References: <256360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256360#issuecomment-1766227594
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry I didn't find #150655. Let me close this one as duplicate then. I'm not sure I agree with the fact that this is a Bazel bug, since arguably Bazel uses the compilers "correctly", except it doesn't use the provided wrappers that automatically add the C++ header files, which is ultimately down to flexibility since one might want to use a different standard library (or ship their own). But that's besides the point.

Eventually I got things to compile using Clang $CC with the right C++ flags though, but I can't find the right incarnation now. I'll close this bug and update it if I find the right set of commands.
