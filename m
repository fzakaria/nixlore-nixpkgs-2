From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcxx: link correct libcxxabi version
Date: Mon, 21 Nov 2022 10:34:16 +0000
Message-ID: <201268.c1321842001@nixpkgs.nixlore.dev>
In-Reply-To: <201268@nixpkgs.nixlore.dev>
References: <201268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201268#issuecomment-1321842001
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's pretty bad. I was unable to get around to this sooner because of circumstances.

Ping @vcunat. I believe the last staging-next merge is happening today (https://github.com/NixOS/nixpkgs/pull/200868). This is a darwin stdenv rebuild. How do you feel about merging this into staging-next before it lands?

Devil's advocate: As mentioned, it only happens on non-default v11 LLVM, and only on Darwin I believe. It may be tempting to call this niche, also because it's gone under the radar for quite some time.
