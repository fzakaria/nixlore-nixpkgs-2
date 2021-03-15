From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine (5.12.10) build failed on macOS
Date: Mon, 15 Mar 2021 15:19:02 +0000
Message-ID: <116358.c799504072@nixpkgs.nixlore.dev>
In-Reply-To: <116358@nixpkgs.nixlore.dev>
References: <116358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116358#issuecomment-799504072
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And /usr/lib/libsandbox.1.dylib is present on the filesystem and you are building without a sandbox?

I cannot use a sandbox.  Looks like macOS Big Bur cannot build with a sandbox.

Sorry, edited.  When adding `darwin.apple_sdk.frameworks.CoreMediaIO` to the propagatedBuildInputs/buildInputs, the libsandbox.1.dylib issue still happends.
