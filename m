From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden explicit libc++abi linking for LLVM stdenv
Date: Mon, 18 Jul 2022 15:20:12 +0000
Message-ID: <181485.r1042037494@nixpkgs.nixlore.dev>
In-Reply-To: <181485@nixpkgs.nixlore.dev>
References: <181485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181485#pullrequestreview-1042037494
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently running these builds to verify this works on x86_64-darwin hardware.

Do we know what the rationale was to guard it behind `isLinux` in the first place?
