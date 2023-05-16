From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb 4.2 does not start correctly (with unifi-controller)
Date: Tue, 16 May 2023 06:41:52 +0000
Message-ID: <224201.c1549076192@nixpkgs.nixlore.dev>
In-Reply-To: <224201@nixpkgs.nixlore.dev>
References: <224201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224201#issuecomment-1549076192
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m leaning towards the unifi controller corrupting the mongo database when loads are more write heavy (more detailed metrics). Closing this issue, the only potential nixos specific parts of it would be better failure detection, since right now the systemd unit hangs and can’t be stopped if any database corruption has happened.
