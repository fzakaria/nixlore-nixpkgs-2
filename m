From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tracy: fix build on macos (fixes #223469)
Date: Thu, 30 Mar 2023 02:02:21 +0000
Message-ID: <223835.c1489578186@nixpkgs.nixlore.dev>
In-Reply-To: <223835@nixpkgs.nixlore.dev>
References: <223835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223835#issuecomment-1489578186
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagisa this fixes the build. I'm not sure though why I need to access that framework through the darwin symbol, whereas AppKit does not require that.
