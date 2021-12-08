From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: CoBang
Date: Wed, 08 Dec 2021 22:05:47 +0000
Message-ID: <149074.c989264852@nixpkgs.nixlore.dev>
In-Reply-To: <149074@nixpkgs.nixlore.dev>
References: <149074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149074#issuecomment-989264852
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The gtksink probably needs more debugging. Maybe environment variables needs to be passed with a wrapper script?

Good news, the issue with gtksink is that I needed to enable gtkSupport for the GStreamer good plugins. It was a similar case to what happened to the corebird/cawbird package. After enabling it, now it shows the camera.

Did a cleanup of unnecessary packages and threw the PR. If you can test it, I would appreciate it a bunch :)
