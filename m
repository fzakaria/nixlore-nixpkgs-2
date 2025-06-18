From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-validity: init at 0.12
Date: Wed, 18 Jun 2025 21:58:04 +0000
Message-ID: <158169.c2985807421@nixpkgs.nixlore.dev>
In-Reply-To: <158169@nixpkgs.nixlore.dev>
References: <158169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158169#issuecomment-2985807421
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I recently accquired a laptop with a Validity fingerprint sensor, I am interested in landing this package, and potentially also related services. Though, at the moment I am slightly struggling in getting it working at all. @GovanifY would you mind giving me some pointers how you set everything up on your end?

Hi,

Looking at my git log this seems to be the patch that I used back then, basically using this package as an overlay and configuring fprintd provider to be open-fprintd.

https://0x0.st/86ha.patch
