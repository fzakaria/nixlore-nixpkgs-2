From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS application are unable to find OpenGL drivers
Date: Tue, 21 Jul 2020 13:54:39 +0000
Message-ID: <93489.c661876101@nixpkgs.nixlore.dev>
In-Reply-To: <93489@nixpkgs.nixlore.dev>
References: <93489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93489#issuecomment-661876101
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that using the older mesa is required to cause the problem. If I remove the lines about `hardware.opengl` from `configuration.nix`, this problem disappears (was the problem a bug in the first place? I don't know, please tell me). But it does not help me, because the graphical glitching in xfce is too severe with the default mesa version.
