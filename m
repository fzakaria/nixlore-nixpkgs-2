From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rage: fix macOS build
Date: Sun, 06 Dec 2020 16:59:35 +0000
Message-ID: <106051.c739531210@nixpkgs.nixlore.dev>
In-Reply-To: <106051@nixpkgs.nixlore.dev>
References: <106051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106051#issuecomment-739531210
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm This is the current convention and I'm not sure what was the original reasoning. I can think of one reason: it allows to chain independent overrides `(rage.override { Foundation = foo; }).override { Security = bar; }`.
