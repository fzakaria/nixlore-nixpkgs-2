From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add withDefaultFonts argument
Date: Fri, 27 May 2022 14:54:16 +0000
Message-ID: <174950.c1139695527@nixpkgs.nixlore.dev>
In-Reply-To: <174950@nixpkgs.nixlore.dev>
References: <174950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174950#issuecomment-1139695527
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make more sense to write a wrapper function that can do this for any package?  It's a problem also for running at least Electron applications in a sandbox (some of them [do have CLIs](https://github.com/NixOS/nixpkgs/pull/173589)!), so I don't think it makes sense to single out Chromium specifically here.
