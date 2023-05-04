From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Move package overrides to build-support
Date: Thu, 04 May 2023 11:27:30 +0000
Message-ID: <229861.r1412889498@nixpkgs.nixlore.dev>
In-Reply-To: <229861@nixpkgs.nixlore.dev>
References: <229861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229861#pullrequestreview-1412889498
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Not sure how relevant it is to this PR, but how would the package-overrides work when build support for dart is added? Would there be 2 `package-overrides` directories (one in `build-support/flutter` and another in `build-support/dart`)?
Or will it be better to keep a single `package-overrides` directory in `build-support/dart`?

Reviewed-by: FlafyDev <FlafyDev@users.noreply.github.com>
