From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] citrix_workspace: 22.07.0 -> 22.12.0
Date: Thu, 01 Dec 2022 21:23:49 +0000
Message-ID: <196585.c1334463239@nixpkgs.nixlore.dev>
In-Reply-To: <196585@nixpkgs.nixlore.dev>
References: <196585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196585#issuecomment-1334463239
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the 22.07 hashes now. I'd say fixing the wrapper should be addressed in another PR. There's more broken unfortunately, e.g. the usbdaemon has never worked in NixOS (which is needed to forward USB devices, a pretty cool feature!).
