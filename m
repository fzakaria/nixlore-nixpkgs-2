From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logrotate adds bloat to installation media closure
Date: Sun, 27 Feb 2022 10:23:19 +0000
Message-ID: <162001.c1053466982@nixpkgs.nixlore.dev>
In-Reply-To: <162001@nixpkgs.nixlore.dev>
References: <162001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162001#issuecomment-1053466982
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quick follow up on this. First, thanks for the link to RFC42 -- I wasn't aware of the "freeformType" and co framework. Unfortunately logrotate config is a bit special and I wasn't able to warp my head around how to use it to generate a full config from this, so I tried a more direct approach -- I've posted what I have in a draft PR #162063 if you could take a look and advice.

It currently works in this state and does what we wanted, just a few rough edges but I won't have time to finish it for a few more days (probably) so depending on the degree of urgency you feel there is we might want to do the remaining points I've listed in the PR in two steps (e.g. finish fixing obvious problems quickly then continue with config validation steps and cleanup in a follow-up PR); I'd rather take the time to finish it properly but open to other opinions here.

thanks!
