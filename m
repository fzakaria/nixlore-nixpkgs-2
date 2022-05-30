From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg-full` binaries do not run on x86-64 NixOS
Date: Mon, 30 May 2022 16:51:04 +0000
Message-ID: <174334.c1141345117@nixpkgs.nixlore.dev>
In-Reply-To: <174334@nixpkgs.nixlore.dev>
References: <174334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174334#issuecomment-1141345117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This, in theory, should not influence packages I pull from nixpkgs-unstable

In practice it can especially when LD_PRELOAD is used. This is a known issue not specific to ffmpeg-full. Closing as dupe of #170897
