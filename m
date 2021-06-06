From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Sun, 06 Jun 2021 20:21:55 +0000
Message-ID: <125234.c855457309@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-855457309
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. Also note that `config` is supposed to be parsable too so you might need special cases in the other direction. (Sorry I didn't think of this sooner.) (See the funny business around macos/ios/tvos/etc. for some precedent for how to match other things, even if the reason for that logic is quite different.)
