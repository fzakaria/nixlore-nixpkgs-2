From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix cross-compilation
Date: Thu, 05 May 2022 06:26:10 +0000
Message-ID: <171579.c1118216279@nixpkgs.nixlore.dev>
In-Reply-To: <171579@nixpkgs.nixlore.dev>
References: <171579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171579#issuecomment-1118216279
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully this doesn't cause strange regresssions for cross, but this is the easiest solution for now, preventing having to build the native tools first and hacking up the build scripts.
