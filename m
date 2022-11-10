From: "john-shaffer" <john-shaffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srvc: fix build on darwin, set meta.mainProgram
Date: Thu, 10 Nov 2022 19:20:39 +0000
Message-ID: <200574.c1310785451@nixpkgs.nixlore.dev>
In-Reply-To: <200574@nixpkgs.nixlore.dev>
References: <200574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200574#issuecomment-1310785451
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to fix this in rs-srvc in a way that doesn't require a patch. Would it work to just increase the timeout values, or would it be better to create an env var to disable timeouts?
