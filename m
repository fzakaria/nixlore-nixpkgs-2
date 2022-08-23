From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 23 Aug 2022 04:37:02 +0000
Message-ID: <182889.c1223528744@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1223528744
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially, yeah.

I wrote a minimal test that helped me figure out the cause on macOS 12, so I'm hoping this will also be easy here.

Can you:
1. Clone https://github.com/winterqt/go-nix-sb
1. Open Console.app
3. Start a logging session
4. Attempt to build `go_1_17`
5. Stopping the logging session
6. Filter for `Sandbox`
7. Select all with cmd+a, then copy with cmd+c
8. Upload the copied logs here

doing the same for `go_1_18`?

Thanks!
