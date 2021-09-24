From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-notify: init at 1.2.1
Date: Fri, 24 Sep 2021 16:24:43 +0000
Message-ID: <139335.c926762035@nixpkgs.nixlore.dev>
In-Reply-To: <139335@nixpkgs.nixlore.dev>
References: <139335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139335#issuecomment-926762035
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream has a togglable feature `WANT_SD_NOTIFY` that can be set to 0 and make the libsystemd dependency optional
https://github.com/cdown/psi-notify/blob/1.2.1/Makefile#L4

maybe it could be added to this package too?
