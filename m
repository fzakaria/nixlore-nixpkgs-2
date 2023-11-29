From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa broke rendering in Chromium/Chrome/Electron
Date: Wed, 29 Nov 2023 13:57:26 +0000
Message-ID: <244742.c1831945151@nixpkgs.nixlore.dev>
In-Reply-To: <244742@nixpkgs.nixlore.dev>
References: <244742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244742#issuecomment-1831945151
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Boils down to running `rm -rf ~/.config/*/{Default/GPUCache,GrShaderCache,ShaderCache}` and for simplicity just delete it for everything chromium based.

This worked for me on Brave Browser. However it deleted my settings :smiling_face_with_tear:. Make sure to backup/sync your settings/open tabs.
