From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The gdb package on darwin contains no binaries
Date: Tue, 30 Nov 2021 19:45:56 +0000
Message-ID: <147953.c982962494@nixpkgs.nixlore.dev>
In-Reply-To: <147953@nixpkgs.nixlore.dev>
References: <147953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147953#issuecomment-982962494
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `gdb` does not yet support `aarch64-darwin`. Perhaps the build should be made to fail if it does not contain the `gdb` binary? The configure script seems to assume you might still be interested in various other parts of the package but as far as I can tell, none of them end up in the build output.
