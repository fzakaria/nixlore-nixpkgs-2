From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sat, 10 Jun 2023 12:28:41 +0000
Message-ID: <226734.c1585646880@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1585646880
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this PR to the latest version 1.15.0. It appears that the very new minimal `cmake` version required by upstream is in fact not required for the basic build targets.

I also removed the usage of `oneDNN` by default on Linux. This is a breaking change, but I think it is more correct. It should also help with the CI failures on Linux.
