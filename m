From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Thu, 16 Jan 2025 16:10:16 +0000
Message-ID: <205690.c2596132276@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-2596132276
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__structuredAttrs = true` turns out to help make `makeWrapperArgs` overridable. It makes `buildFactorApplication` support only `__structuredAttrs = true` (#287852), and I recently used it to make the Firefox wrapper overridable (#374270). These experiences might help persuade people to go `__structuredAttrs = true`.
