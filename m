From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Wed, 23 Aug 2023 08:23:00 +0000
Message-ID: <242359.c1689509248@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1689509248
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI. Here's the relevant code in `oneVPL` that finds `oneVPL-intel-gpu` or `intel-media-sdk` shared libraries based on `ONEVPL_SEARCH_PATH`.
See: https://github.com/oneapi-src/oneVPL/blob/ca5bbbb057a6e84b103aca807612afb693ad046c/dispatcher/vpl/mfx_dispatcher_vpl_loader.cpp#L560-L568
