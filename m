From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Invalid `SystemCallFilter`
Date: Tue, 14 Dec 2021 17:52:14 +0000
Message-ID: <148009.c993831103@nixpkgs.nixlore.dev>
In-Reply-To: <148009@nixpkgs.nixlore.dev>
References: <148009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148009#issuecomment-993831103
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here some reasoning why systemd dropped this syscall from its default set: https://github.com/systemd/systemd/blob/285a6908eb08f32b51e5ca9eae8a9317179d33c4/NEWS#L4476

>  The mincore() system call has been dropped from the @system-service
          system call filter group, as it is pretty exotic and may potentially
          used for side-channel attacks.
