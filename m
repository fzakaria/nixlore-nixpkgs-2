From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: hardwire path to libGL.so.1 the intended way
Date: Wed, 03 Feb 2021 09:40:47 +0000
Message-ID: <111689.r582172319@nixpkgs.nixlore.dev>
In-Reply-To: <111689@nixpkgs.nixlore.dev>
References: <111689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111689#pullrequestreview-582172319
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to convince myself that the path actually gets embedded, from `strings` and dynamic loading debugging, I don't see the hardcoded path.
