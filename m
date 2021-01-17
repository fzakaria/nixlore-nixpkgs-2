From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks: patch out hardcoded path
Date: Sun, 17 Jan 2021 19:06:54 +0000
Message-ID: <109608.c761863268@nixpkgs.nixlore.dev>
In-Reply-To: <109608@nixpkgs.nixlore.dev>
References: <109608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109608#issuecomment-761863268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've changed it so the patch is only included when the platform is Linux, which should hopefully unbreak darwin (since it seems that the extra pulseaudio dependency broke it).

Good intention but normally we do not apply patches conditionally to prevent bit rot. I am not sure if it is okay here.
