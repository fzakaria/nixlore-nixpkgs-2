From: "erincandescent" <erincandescent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove `nixpkgs.config.pulseaudio`; build packages with Pulse support by default
Date: Thu, 30 Sep 2021 15:48:55 +0000
Message-ID: <139344.c931445485@nixpkgs.nixlore.dev>
In-Reply-To: <139344@nixpkgs.nixlore.dev>
References: <139344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139344#issuecomment-931445485
X-GitHub-Login: erincandescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way we could just make `nixpkgs.config.pulseaudio` default to true if `isLinux` and nuke the adhoc logic from all of the consumers of it?

It seems like a broadly useful setting and it's probably silly to have individual packages making decisions on defaults
