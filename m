From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Tue, 07 Jul 2020 11:45:34 +0000
Message-ID: <92220.c654799266@nixpkgs.nixlore.dev>
In-Reply-To: <92220@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#issuecomment-654799266
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse thank you for the thorough review, I think I've fixed everything you found except for the systemd hardening. Since the server is running as an unprivileged user I hope its not an issue. I'm not comfortable throwing a systemd security salad at it, unless there were a set of re-usable rules that I could apply.
