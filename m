From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebCord
Date: Mon, 12 Sep 2022 14:47:50 +0000
Message-ID: <183061.c1243854776@nixpkgs.nixlore.dev>
In-Reply-To: <183061@nixpkgs.nixlore.dev>
References: <183061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183061#issuecomment-1243854776
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a shot at trying to package this from source, but it seems that for whatever reason, the nixpkgs' Electron crashes with SIGTRAP when trying to run with source. I haven't had much luck using `strace` on Electron to find a root cause either. Haven't tried using the AppImage yet, though.
