From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashing on launch
Date: Sun, 27 Feb 2022 23:45:09 +0000
Message-ID: <161944.c1053726040@nixpkgs.nixlore.dev>
In-Reply-To: <161944@nixpkgs.nixlore.dev>
References: <161944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161944#issuecomment-1053726040
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try with https://github.com/guibou/nixGL

The root of the issue is that NixOS currently mounts everything video graphics related to `/run/opengl-driver/`, so that's the assumption that nixpkgs' steam makes as well.
