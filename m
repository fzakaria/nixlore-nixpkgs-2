From: "AshtonKem" <AshtonKem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/serial/by-id missing
Date: Sun, 26 Mar 2023 22:53:51 +0000
Message-ID: <223258.c1484249585@nixpkgs.nixlore.dev>
In-Reply-To: <223258@nixpkgs.nixlore.dev>
References: <223258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223258#issuecomment-1484249585
X-GitHub-Login: AshtonKem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're correct, I was slightly sloppy in my description. I expect a symlink from '/dev/serial/by-id/<foo>' to '/dev/ttyUSBX', but no such links exist.

I will attempt updating and see if that resolves the issue.
