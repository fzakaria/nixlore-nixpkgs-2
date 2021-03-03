From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.2 -> 1.18.1
Date: Wed, 03 Mar 2021 00:19:41 +0000
Message-ID: <114896.c789320248@nixpkgs.nixlore.dev>
In-Reply-To: <114896@nixpkgs.nixlore.dev>
References: <114896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114896#issuecomment-789320248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But yeah, I can see the stack overflow when trying to do a nixpkgs-review on this.

Same for me:

> error: stack overflow (possible infinite recursion)

This would break the channel from advancing and got reverted in the past.
