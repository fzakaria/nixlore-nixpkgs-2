From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system instability after updating systems
Date: Sun, 13 Dec 2020 12:30:07 +0000
Message-ID: <106791.c744000797@nixpkgs.nixlore.dev>
In-Reply-To: <106791@nixpkgs.nixlore.dev>
References: <106791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106791#issuecomment-744000797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sounds like a broken user session.. did you try restarting (running reboot as root should work)?

Yes. For the Nix segfault: It was reproducable across session across systems. 
For the libsystemd one: Running reboot as root user did _not_ work because the system init process was not responding.
