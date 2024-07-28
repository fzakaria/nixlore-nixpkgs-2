From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS's systemd abstraction doesn't work with systemd template units
Date: Sun, 28 Jul 2024 06:01:34 +0000
Message-ID: <135557.c2254355615@nixpkgs.nixlore.dev>
In-Reply-To: <135557@nixpkgs.nixlore.dev>
References: <135557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135557#issuecomment-2254355615
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override.conf should not have an exec setting, the the template service defines exec. Also the status dead looks as expected.
I see no degradation.
