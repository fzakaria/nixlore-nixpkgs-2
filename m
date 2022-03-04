From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "darwin.apple_sdk.frameworks.IOSurface: use Libsystem instead of xpc (#161561)"
Date: Fri, 04 Mar 2022 17:24:04 +0000
Message-ID: <162681.r900508253@nixpkgs.nixlore.dev>
In-Reply-To: <162681@nixpkgs.nixlore.dev>
References: <162681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162681#pullrequestreview-900508253
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm OK with the revert since it's necessary. It's a bit of a step back though. Would leaving a comment that it should probably depend on Libsystem instead as soon as the libcxx situation is sorted help us remember to fix this up?
