From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbook: init at 1.4.6
Date: Wed, 26 Apr 2023 21:57:25 +0000
Message-ID: <228401.c1524093650@nixpkgs.nixlore.dev>
In-Reply-To: <228401@nixpkgs.nixlore.dev>
References: <228401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228401#issuecomment-1524093650
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could be that it needs darwin.apple_sdk.frameworks.CoreServices as some other mdbook-related packages do, but I personally can't test on darwin due to lack of a machine.

looks like it needs `Security` on darwin
