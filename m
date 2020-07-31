From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel is currently broken on Darwin
Date: Fri, 31 Jul 2020 06:18:44 +0000
Message-ID: <93787.c666949054@nixpkgs.nixlore.dev>
In-Reply-To: <93787@nixpkgs.nixlore.dev>
References: <93787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93787#issuecomment-666949054
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not quite sure what the actual error message produced by bazel. However to debug this, you can do `export NIX_DEBUG=1` to see what flags are passed to the actual gcc.
