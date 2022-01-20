From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Thu, 20 Jan 2022 14:42:57 +0000
Message-ID: <154928.c1017579897@nixpkgs.nixlore.dev>
In-Reply-To: <154928@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#issuecomment-1017579897
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli: It's common practice to use the stable NixOS release for the system modules and run services with binaries from unstable on top of that. When the glibc minor release differs between stable and unstable, #155655 won't work for these services. 
So +1 for this PR, I don't see a simpler way to achieve this.
