From: "domust" <domust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Thu, 14 Jan 2021 19:57:37 +0000
Message-ID: <101864.c760441466@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-760441466
X-GitHub-Login: domust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar's solution worked. I was able to run the service, but new problems appeared:
1. Service is not started by default, I've probably missed something in the service configuration.
2. The daemon tries to access files at `/var/lib/nordvpn/data/`, but those are at `$out/var/lib/nordvpn/data/` and I was thinking if I could do something like `patchelf` again.
