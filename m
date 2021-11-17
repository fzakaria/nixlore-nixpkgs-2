From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS responses are cached
Date: Wed, 17 Nov 2021 14:15:43 +0000
Message-ID: <135888.c971622543@nixpkgs.nixlore.dev>
In-Reply-To: <135888@nixpkgs.nixlore.dev>
References: <135888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135888#issuecomment-971622543
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been iterating a bit with @erikarvstedt on how to accomplish https://github.com/NixOS/nixpkgs/issues/55276 in a non-breaking fashion, which would put nscd out of the loop for most of the requests. This is still WIP though.
