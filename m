From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vkcapture: enable 32bit support
Date: Sun, 28 Aug 2022 22:06:07 +0000
Message-ID: <188699.r1087918502@nixpkgs.nixlore.dev>
In-Reply-To: <188699@nixpkgs.nixlore.dev>
References: <188699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188699#pullrequestreview-1087918502
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified it builds, we have the layer file, I verified we can run 32-bits vkcube with the said layer. But I can't test further as for some reason my OBS loads with EGL but vkcapture-plugin insists it's in a non-EGL system :roll_eyes:
While I look for a solution, could you tell me if the 64bit `obs-glcatpure` works with 32bit glxgears?
