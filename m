From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimPackages.pixie: 1.1.3 -> 3.1.2
Date: Mon, 03 Jan 2022 16:01:08 +0000
Message-ID: <153233.c1004189299@nixpkgs.nixlore.dev>
In-Reply-To: <153233@nixpkgs.nixlore.dev>
References: <153233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153233#issuecomment-1004189299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know much about nim in general, but the way I understand it the nim_builder points to all the dependencies' source directories in the config.nims and bypasses nimble completely, correct?

Correct, I decided it was more maintainable to re-implement Nimble than to make it work in the sandbox.
