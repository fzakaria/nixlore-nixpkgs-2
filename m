From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-notify: init at 1.2.1
Date: Fri, 24 Sep 2021 16:44:36 +0000
Message-ID: <139335.c926773941@nixpkgs.nixlore.dev>
In-Reply-To: <139335@nixpkgs.nixlore.dev>
References: <139335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139335#issuecomment-926773941
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the suggestions, they make sense to me.

> upstream has a togglable feature `WANT_SD_NOTIFY` that can be set to 0 and make the libsystemd dependency optional
> https://github.com/cdown/psi-notify/blob/1.2.1/Makefile#L4
> 
> maybe it could be added to this package too?

Possibly, but I don't intend to use it without that. We can discuss this once there's a user who intends to use it this way.
