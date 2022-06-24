From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Fri, 24 Jun 2022 12:11:52 +0000
Message-ID: <176661.c1165512664@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1165512664
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this gets in, would we use that SDK for building go binaries on aarch64-darwin?

This is the SDK used by aarch64-darwin being made available to x86_64-darwin. If go binaries are now failing to build on aarch64-darwin, then it may be necessary to make available newer SDKS, but that would be a separate PR.

Edit: Maybe I am misunderstanding. If it’s that go binaries build on one platform but not the other due to the SDK, this PR should allow that to be fixed.
