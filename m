From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Encourage maintainers to test cross-building
Date: Sat, 29 Aug 2020 10:16:50 +0000
Message-ID: <96568.c683269760@nixpkgs.nixlore.dev>
In-Reply-To: <96568@nixpkgs.nixlore.dev>
References: <96568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96568#issuecomment-683269760
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't need to have an air-tight solution here to remove a lot of issues from the current state of things.

That I agree with.

> The issue I encounter the most when dealing with cross-build issues is that dependencies are not correctly defined, eg. using buildInputs instead of nativeBuildInputs 

Here using `strictDeps = true;` throughout would help a lot. Basically one large PR setting `strictDeps = true;` for all packages that we can cross-compile already would probably go a long way for keeping them working. Maybe we should ask authors to set that attribute?
