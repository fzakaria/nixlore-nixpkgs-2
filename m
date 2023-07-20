From: "jalaziz" <jalaziz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 2.20.2 -> 2.32.0
Date: Thu, 20 Jul 2023 17:02:12 +0000
Message-ID: <244453.c1644277390@nixpkgs.nixlore.dev>
In-Reply-To: <244453@nixpkgs.nixlore.dev>
References: <244453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244453#issuecomment-1644277390
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I'm able to reproduce the error. Looking into it.

Hmmmm, I didn't get those pass through tests errors when running the tests locally. In fact, I got an error about the versions not matching due to the previous `substituteInPlace` code.
