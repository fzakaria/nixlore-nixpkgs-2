From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift-format: init at 0.50700.1
Date: Fri, 05 May 2023 18:07:11 +0000
Message-ID: <195450.c1536601736@nixpkgs.nixlore.dev>
In-Reply-To: <195450@nixpkgs.nixlore.dev>
References: <195450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195450#issuecomment-1536601736
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> swift-format is part of the swift pkg, but that package does not build on Darwin

swift from `master` builds on `aarch64-darwin` but no longer includes `swift-format`.

@stephank it looks like swift-format used to be a part of the `swift` package, but was removed recently (maybe when Darwin support was introduced?). Should / could it be reintroduced there as an alternative to this package?
