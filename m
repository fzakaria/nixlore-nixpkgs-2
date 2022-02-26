From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modprobe: install systemd's modprobe options
Date: Sat, 26 Feb 2022 16:33:31 +0000
Message-ID: <161391.c1052283094@nixpkgs.nixlore.dev>
In-Reply-To: <161391@nixpkgs.nixlore.dev>
References: <161391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161391#issuecomment-1052283094
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that before the kernel would auto create the interface when the
module loaded. Obviously the declarative config in NixOS should be
handling that or I would expect it to fail on any subsequent dummy
interfaces. 

On February 26, 2022, GitHub ***@***.***> wrote:
> I guess that would explain it.
>

—
Reply to this email directly, view it on GitHub
<https://github.com/NixOS/nixpkgs/pull/161391#issuecomment-1052279370>,
or unsubscribe <https://github.com/notifications/unsubscribe-
auth/AAASXLGFJQ6SK3VTHOJFAEDU5D525ANCNFSM5PB4366Q>.
You are receiving this because your review was requested.Message ID:
***@***.***>
