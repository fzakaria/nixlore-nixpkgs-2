From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd.socket fails after some disconnections.
Date: Thu, 12 Nov 2020 04:56:02 +0000
Message-ID: <99127.c725836890@nixpkgs.nixlore.dev>
In-Reply-To: <99127@nixpkgs.nixlore.dev>
References: <99127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99127#issuecomment-725836890
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this as well although very soon after booting. Setting `services.openssh.startWhenNeeded = false;` works around the issue for now.
