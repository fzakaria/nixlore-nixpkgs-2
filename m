From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deno: 1.6.3 -> 1.8.0 -> 1.8.1
Date: Wed, 03 Mar 2021 09:40:27 +0000
Message-ID: <110156.c789579339@nixpkgs.nixlore.dev>
In-Reply-To: <110156@nixpkgs.nixlore.dev>
References: <110156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110156#issuecomment-789579339
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not been much luck building `librusty_v8.a` I might come back to it at some point in the future but https://github.com/denoland/rusty_v8/pull/628 added aarch64 linux back, https://github.com/denoland/rusty_v8/releases/tag/v0.20.0 has the prebuilt lib, and https://github.com/denoland/deno/releases/tag/v1.8.0 uses v0.20.0 so we're good to go

Just sorting out the update now
