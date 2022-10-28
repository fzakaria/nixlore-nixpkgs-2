From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-bin: relax protobuf, tensorboard version constraints to fix build
Date: Fri, 28 Oct 2022 18:56:13 +0000
Message-ID: <198321.c1295346908@nixpkgs.nixlore.dev>
In-Reply-To: <198321@nixpkgs.nixlore.dev>
References: <198321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198321#issuecomment-1295346908
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `pythonRelaxDepsHook` offer a way to remove dependencies altogether? For better or worse that is required in the tensorflow-bin derivation for the libclang, keras, and tensorlow-io-gcs-filesystem dependencies.
