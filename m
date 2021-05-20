From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_12: init
Date: Thu, 20 May 2021 10:56:17 +0000
Message-ID: <123774.c844980510@nixpkgs.nixlore.dev>
In-Reply-To: <123774@nixpkgs.nixlore.dev>
References: <123774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123774#issuecomment-844980510
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @cw789 on keeping versions officially supported upstream. I think nixpkgs user are going to expect all stable versions to be packaged and maintained.

On the default version, I would use the latest version, and keep it at the same version for the duration of the NixOS release (i.e. the release track would not change on 20.09, 21.05, etc.), but changes on nixos-unstable, and notify breaking changes on the release notes.

If users are worried of breaking changes, they can still pin the Elixir release track, which we could recommend in the manual.

But breaking changes will happen nonetheless, I think the best we can do is being predictable, by following upstream.
