From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.19 -> 6.20
Date: Sun, 24 Oct 2021 13:47:43 +0000
Message-ID: <142694.c950328449@nixpkgs.nixlore.dev>
In-Reply-To: <142694@nixpkgs.nixlore.dev>
References: <142694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142694#issuecomment-950328449
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Windows applications seem to work well with the new wineStaging, but I'm also seeing a build failure for `yabridge`.
I think we need to update that package and include https://github.com/robbert-vdh/yabridge/commit/5be149cb525a638f7fc3adf84918c8239ee50ecf
