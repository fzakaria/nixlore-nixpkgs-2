From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.11] Can't Compose Email in Evolution (WebKitGtk issue)
Date: Sun, 17 Apr 2022 10:59:28 +0000
Message-ID: <168645.c1100853009@nixpkgs.nixlore.dev>
In-Reply-To: <168645@nixpkgs.nixlore.dev>
References: <168645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168645#issuecomment-1100853009
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar You are my personal hero today! This works. Will add this to the upstream ticket in Evolution.

The weird thing is that I don't have an nvidia GPU like people in the referenced issue, but boring Intel iGPU.

What is the path forward here? Wrapping evolution to always set this environment variable?
