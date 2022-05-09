From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emscripten tries to write to /nix/store
Date: Mon, 09 May 2022 17:13:20 +0000
Message-ID: <139943.c1121362329@nixpkgs.nixlore.dev>
In-Reply-To: <139943@nixpkgs.nixlore.dev>
References: <139943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139943#issuecomment-1121362329
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that #172207 attempts to resolve this by just creating a local dot directory for each package. I'm not sure how else this could be addressed with a more global system-wide cache given the restrictions on previous derivations being writable.
