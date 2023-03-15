From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Wed, 15 Mar 2023 13:56:47 +0000
Message-ID: <219778.c1470057002@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1470057002
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ we can safely ignore that since we're not using their vendored nsync version and instead providing our own. Not sure how easy that is to rectify.

One thing I'm curious about is the diff b/w cuda and non-cuda fetchAttrs versions... it's not clear to me what the difference would be between them
