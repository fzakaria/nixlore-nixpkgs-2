From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks: patch out hardcoded path
Date: Sun, 17 Jan 2021 09:04:33 +0000
Message-ID: <109608.c761758124@nixpkgs.nixlore.dev>
In-Reply-To: <109608@nixpkgs.nixlore.dev>
References: <109608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109608#issuecomment-761758124
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I wasn't sure about was whether to add a `wrapProgram` that adds pulseaudio and libnotify to the PATH (but only on Linux?). I currently do that in my nixos config, but it also makes sense to do this in the package, I think.
