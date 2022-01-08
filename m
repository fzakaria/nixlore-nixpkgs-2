From: "drperceptron" <drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild for nixos-21.11: `boot.kernel.sysctl.net.core.rmem_max` is defined multiple times
Date: Sat, 08 Jan 2022 04:39:34 +0000
Message-ID: <151512.c1007884469@nixpkgs.nixlore.dev>
In-Reply-To: <151512@nixpkgs.nixlore.dev>
References: <151512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151512#issuecomment-1007884469
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m I have followed your instruction and it corrected the reported issue. Building a system with both services enabled works (21.11). Thank you.

I attempted to take the initiative and figure out more about how mkDefault works. We could possibly change mkDefault/how it is evaluated to mean something like "the maximum of this mkDefault and any previous mkDefault values." (Maximum works here but presumably isn't an appropriate policy for all options.) I was entirely out of my depth. Let's consider this closed unless somebody better informed than myself has strong opinions on the matter/better knowledge of the code base.
