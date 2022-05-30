From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procs: unbreak on darwin
Date: Mon, 30 May 2022 16:36:26 +0000
Message-ID: <175471.c1141335934@nixpkgs.nixlore.dev>
In-Reply-To: <175471@nixpkgs.nixlore.dev>
References: <175471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175471#issuecomment-1141335934
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't work out why its not building. The library in question (libproc) builds fine on its own, in x86_64 mode as well as aarch64-mode. Also even if it I could work out what was wrong, I'm not sure its possible to patch a rust dependency
