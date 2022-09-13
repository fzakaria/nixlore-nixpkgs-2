From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange undefined symbol error under unknown circumstances
Date: Tue, 13 Sep 2022 00:16:42 +0000
Message-ID: <96654.c1244734983@nixpkgs.nixlore.dev>
In-Reply-To: <96654@nixpkgs.nixlore.dev>
References: <96654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96654#issuecomment-1244734983
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped Not sure about the problem, but the fix was to `dontStrip = 1`, because stripping cross compiled binaries downloaded from the internet before autoPatchelfHook'ing them breaks everything.
