From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Thu, 15 Apr 2021 06:19:15 +0000
Message-ID: <119376.c820147622@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-820147622
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, if you have the infrastructure in place to patch in the path automatically, I agree that's definitely the best choice. I wasn't aware of that.

@emmanuelrosa I can add a `QUTE_WEBENGINE_LIB_DIR` environment variable if @dotlambda agrees that's a good idea. Happy to do what I can (within reason :laughing:) to reduce the need for distribution-specific patches, makes things easier for everyone involved.
