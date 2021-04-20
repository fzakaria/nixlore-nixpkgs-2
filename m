From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.1.0 -> 7.1.3
Date: Tue, 20 Apr 2021 08:36:38 +0000
Message-ID: <116068.c823092581@nixpkgs.nixlore.dev>
In-Reply-To: <116068@nixpkgs.nixlore.dev>
References: <116068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116068#issuecomment-823092581
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hurricanehrndz Thank you for thorough investigation!

Regarding execution flag: I unpacked 7.1.0 and 7.1.3 archives on my ubuntu machine, in both cases `pwsh` comes with `.rw-r--r--` permissions. Maybe something changed on the nix side of things? I am out of my depth here.

In my (inexperienced) opinion, it is worth submitting your overlay as a PR =)
