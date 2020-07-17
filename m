From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 11:03:43 +0000
Message-ID: <93305.r450568362@nixpkgs.nixlore.dev>
In-Reply-To: <93305@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#pullrequestreview-450568362
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is this kind of sandboxing going to interact with non-trivial Postfix installations that run, say a mailing list server or reflector scripts or any other mail service that needs resources other than Postfix itself?

Running the daemon in a sandbox feels like a rather intrusive change. This should definitely be opt-in.
