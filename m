From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: Disable PrivateTmp setting for Netdata service
Date: Sun, 20 Jun 2021 20:42:20 +0000
Message-ID: <127382.c864609298@nixpkgs.nixlore.dev>
In-Reply-To: <127382@nixpkgs.nixlore.dev>
References: <127382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127382#issuecomment-864609298
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it not be better to patch it so it uses /run?

@wmertens  I disagree. Other software that is not distributed with Netdata might want to communicate with it using the IPC socket. I would also generally like to avoid distro-specific patches when they are not absolutely necessary.
