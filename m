From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xcode: add automated download helper
Date: Mon, 01 Dec 2025 18:31:04 +0000
Message-ID: <245826.c3598220978@nixpkgs.nixlore.dev>
In-Reply-To: <245826@nixpkgs.nixlore.dev>
References: <245826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245826#issuecomment-3598220978
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we can legally redistribute binary Xcode tools from Hydra.

Long as you make the user agree to the legal licence of apple. This is the same with msvc sdk I would assume this would be possible.

https://www.apple.com/legal/sla/docs/xcode.pdf

## Section: Permitted Uses and Restrictions

A. Install a reasonable number of copies of the Apple Software on Apple-branded computers that
are owned or controlled by You to be used internally by You or Your Authorized Developers only as
follows:
- (i) You may use the Xcode Developer Tools to test and develop application and other software;
- (ii) You may use the macOS SDKs to test and develop application and other software;
- (iii) You may use the Apple SDKs (excluding the macOS SDK) solely to test and develop
Applications that are specifically for use with the applicable Apple-branded products for which the SDK
is targeted, unless otherwise permitted by Apple in writing; and
- (iv) You may use the Apple Services solely to test and develop Applications that are specifically for
use on Apple-branded products, unless otherwise permitted by Apple in writing.
Except as otherwise expressly set forth in Section 2.2.B., You may not distribute any Applications
developed using the Apple SDKs (excluding the macOS SDK) absent entering into a separate written
agreement with Apple.

**Note: I am not a lawyer (IANAL) so take this with a grain of salt, but I would recommend contacting apple to get explicit permission**
