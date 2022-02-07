From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Mon, 07 Feb 2022 12:05:43 +0000
Message-ID: <158076.c1031393881@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1031393881
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll give native inputs a go, but given it's in the same group of symlinks as clang (which works) I'm not expecting much.
I looked at patching the option itself, however it doesn't exist directly in the v8 sources. It could come from somewhere internal to bazel or ninja build systems.
