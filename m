From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Thu, 19 Nov 2020 22:59:23 +0000
Message-ID: <104225.c730689101@nixpkgs.nixlore.dev>
In-Reply-To: <104225@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#issuecomment-730689101
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm likely to close this in favor of #103501 . The other PR encourages better behavior by having individuals listing their dependencies in the appropriate `nativeBuildInputs` attr. I will instead just try to update example to use `nativeBuildInputs` instead of `buildInputs`
