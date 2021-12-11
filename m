From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.freon: 44 -> 45
Date: Sat, 11 Dec 2021 22:45:02 +0000
Message-ID: <150168.c991799678@nixpkgs.nixlore.dev>
In-Reply-To: <150168@nixpkgs.nixlore.dev>
References: <150168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150168#issuecomment-991799678
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinas I tried it out in my VM, and it displays "Install lm-sensors" or something. I could get none of the sensors to work, even those that should not depend on any additional packages. If `lm-sensors` is required to get anything to work at all, then please patch the paths so that it automatically gets installed.

Generally, I'd also appreciate if this extension was converted to an override with fixes, so that we can use the automatically packaged extensions as basis.
