From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sun, 29 Jan 2023 14:53:33 +0000
Message-ID: <208537.c1407684725@nixpkgs.nixlore.dev>
In-Reply-To: <208537@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#issuecomment-1407684725
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should every instance of e.g. Cargo and pip be from buildPackages, as makeWrapper is?

No, thats just a workaround for hooks in buildInputs / hook in nativeBuildInputs but splicing not working
