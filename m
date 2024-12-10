From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: outsource component tests
Date: Tue, 10 Dec 2024 04:24:43 +0000
Message-ID: <155060.c2530286265@nixpkgs.nixlore.dev>
In-Reply-To: <155060@nixpkgs.nixlore.dev>
References: <155060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155060#issuecomment-2530286265
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis We merge Home Assistant updates into master anyway. You can even run all component tests in nixpgs-review, it doesn't take much time. As long as the rebuild count on Darwin is low, uv updates can just target master.
