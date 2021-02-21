From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 21 Feb 2021 21:31:19 +0000
Message-ID: <102547.c782930297@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-782930297
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilya-fedin the 0.3.21 PR changes the nixos module so it doesn't put pipewire.conf into /etc at all and just sets an environment value to point to the file instead.This feature was removed upstream so from 0.3.22 it will be the way it used to again (since there will be a lot more config files).
