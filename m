From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Thu, 16 Sep 2021 16:01:56 +0000
Message-ID: <137512.c921031702@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-921031702
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is indeed strange but 🤷‍♂️. I also don't understand clang and when it needs to create a directory, see for example https://github.com/kovidgoyal/kitty/pull/3044, where I removed code to create a temporary directory again after introducing it in a previous PR without proper testing.
