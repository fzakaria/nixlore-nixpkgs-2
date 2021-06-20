From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jitsi-meet: stable/jitsi-meet_5390 -> stable/jitsi-meet_5963
Date: Sun, 20 Jun 2021 09:47:33 +0000
Message-ID: <127236.c864527663@nixpkgs.nixlore.dev>
In-Reply-To: <127236@nixpkgs.nixlore.dev>
References: <127236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127236#issuecomment-864527663
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In local testing the test runs out of memory, but adding `virtualisation.memorySize = 512;` to the server block fixes that.
