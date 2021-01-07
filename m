From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslang: 8.13.3743 -> 11.1.0
Date: Thu, 07 Jan 2021 22:11:15 +0000
Message-ID: <108526.c756418969@nixpkgs.nixlore.dev>
In-Reply-To: <108526@nixpkgs.nixlore.dev>
References: <108526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108526#issuecomment-756418969
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 this broke `libplacebo` and at least `mpv`. Why was it merged despite the 19 build failures?
See https://github.com/NixOS/nixpkgs/issues/108723 for more details. I'm not sure yet why this breaks `libplacebo` though.
