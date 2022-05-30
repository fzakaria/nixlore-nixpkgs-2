From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm4tools: init at 0.1.3
Date: Mon, 30 May 2022 13:35:29 +0000
Message-ID: <175052.c1141169091@nixpkgs.nixlore.dev>
In-Reply-To: <175052@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052#issuecomment-1141169091
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why this PR causes so many rebuilds while the change in libusb1 should affect only windows :thinking:

It also sets `dontAddDisableDepTrack = false;` on every other platform (previous value: `null`).
