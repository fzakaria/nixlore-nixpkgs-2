From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: remove the lib fix-point
Date: Thu, 09 Dec 2021 16:49:45 +0000
Message-ID: <149881.r827944116@nixpkgs.nixlore.dev>
In-Reply-To: <149881@nixpkgs.nixlore.dev>
References: <149881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149881#pullrequestreview-827944116
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good change, but also a breaking change. Users of `lib.extend` should be given time to migrate their code with a deprecation message. The message should reference documentation that helps them migrate. They'll need to learn about `specialArgs` for example.
