From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda fails to build Hello world
Date: Tue, 02 Mar 2021 12:26:29 +0000
Message-ID: <114787.c788872355@nixpkgs.nixlore.dev>
In-Reply-To: <114787@nixpkgs.nixlore.dev>
References: <114787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114787#issuecomment-788872355
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But `Unsolved metas` is a some kind of error?

Yes, it means that Agda failed to resolved some meta variables (like types, or kinds of types). But this is a good sign in your case, it means that at least running Agda succeeded, and it found a type error.
