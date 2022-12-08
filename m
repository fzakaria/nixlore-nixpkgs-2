From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut-bin: 3.46.2 -> 3.48.2, refactor expression, and add aarch64-darwin support
Date: Thu, 08 Dec 2022 14:06:02 +0000
Message-ID: <154838.c1342789406@nixpkgs.nixlore.dev>
In-Reply-To: <154838@nixpkgs.nixlore.dev>
References: <154838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154838#issuecomment-1342789406
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `hostPlatform` directly instead of `stdenvNoCC.hostPlatform`.
