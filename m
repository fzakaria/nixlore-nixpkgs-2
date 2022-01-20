From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tortoisehg: 5.9 -> 6.0
Date: Thu, 20 Jan 2022 01:03:47 +0000
Message-ID: <155636.c1017015028@nixpkgs.nixlore.dev>
In-Reply-To: <155636@nixpkgs.nixlore.dev>
References: <155636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155636#issuecomment-1017015028
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think smoke test can be done through usage of help output of thg. `thg -h` in a working state should immediately return some text output into a stdout in a working case without opening any GUI. In a case of version mismatch it just spawns a error dialog and nothing is printed to stdout. So, running thg -h > out.txt with a timeout of 1 sec and checking a file afterwards should do the trick. 
I will try to implement this, cause I'm using thg for versioning my configuration.nix :)
