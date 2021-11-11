From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken kernels cannot be "unbroken" with overlays.
Date: Thu, 11 Nov 2021 02:47:46 +0000
Message-ID: <145307.c965941439@nixpkgs.nixlore.dev>
In-Reply-To: <145307@nixpkgs.nixlore.dev>
References: <145307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145307#issuecomment-965941439
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

Disabling the kernel overlays, driSupport, and enabling broken packages still end up with the CONFIG errors, but the driSupport error goes away.

Update 2:
So I'm gonna go on a hunch and say that assertions are thrown before overlays are applied, so you can't even replace a broken kernel?

I wonder if #144930 will fix this.

Update 3: yes broken kernels throw assertion before overlays are applied. above pull request fixed this.
