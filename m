From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Tue, 08 Mar 2022 17:57:51 +0000
Message-ID: <161298.r903384067@nixpkgs.nixlore.dev>
In-Reply-To: <161298@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#pullrequestreview-903384067
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I understand the desire for stability and consistency, but the need for binary wrappers is a fact. If, worst case, we encounter a surprise, we'll learn something :tada:.  +1 on this change.

On the topic of surprises, could you add a test? Even a basic test can rule out most packaging mistakes.
