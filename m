From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Services keep running after main process exit
Date: Tue, 13 Jun 2023 16:56:55 +0000
Message-ID: <237591.c1589692766@nixpkgs.nixlore.dev>
In-Reply-To: <237591@nixpkgs.nixlore.dev>
References: <237591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237591#issuecomment-1589692766
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you mean, in between systemd 253.3 and 253.5 this behaviour did change?

Can you try nixos unstable, but manually setting `systemd.package` to a `253.3` to confirm?
