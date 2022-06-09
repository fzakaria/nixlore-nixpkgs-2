From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut-bin: 3.46.2 -> 3.48.2, refactor expression, and add aarch64-darwin support
Date: Thu, 09 Jun 2022 16:34:13 +0000
Message-ID: <154838.c1151354006@nixpkgs.nixlore.dev>
In-Reply-To: <154838@nixpkgs.nixlore.dev>
References: <154838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154838#issuecomment-1151354006
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to ensure that `src` attribute passes through the Appimage build. Now, the binary builds on all platforms available have `pname` `version`, and `src` passed. This should make updating and overriding easier.
