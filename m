From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarfs: 0.6.1 -> 0.6.2
Date: Mon, 24 Oct 2022 20:37:29 +0000
Message-ID: <197592.c1289584749@nixpkgs.nixlore.dev>
In-Reply-To: <197592@nixpkgs.nixlore.dev>
References: <197592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197592#issuecomment-1289584749
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, yeah, I don't understand why they'd default to x86 if the architecture isn't set, that's just weird. https://github.com/facebook/folly/blob/main/CMakeLists.txt#L79-L91
