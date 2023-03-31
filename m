From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime text 4: cannot save files that require sudo (gksudo and pkexec not found)
Date: Fri, 31 Mar 2023 18:42:08 +0000
Message-ID: <224074.c1492435281@nixpkgs.nixlore.dev>
In-Reply-To: <224074@nixpkgs.nixlore.dev>
References: <224074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224074#issuecomment-1492435281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if you have `/run/wrappers/bin/pkexec`, it should work (some NixOS module enabled by Plasma probably enables it).

You can try running `pkexec touch /etc/nixos/configuration.nix` in Konsole and check the system journal if there are any errors.
