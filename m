From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pantheon updates 2023-04-05
Date: Wed, 05 Apr 2023 02:44:04 +0000
Message-ID: <224750.c1496843198@nixpkgs.nixlore.dev>
In-Reply-To: <224750@nixpkgs.nixlore.dev>
References: <224750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224750#issuecomment-1496843198
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bobby285271/test-pantheon/wiki

- [x] Tested with mutter 43 + G_SLICE=always-malloc
  - The mutter [crash fix patch](https://github.com/NixOS/nixpkgs/commit/3aba8d804a7b5a6e6efe12741a112dbacdc8c01a) is still needed
  - Looks better than my last try with gala 7.0.1, window no longer "flies" everywhere in multitasking view :thinking:
- [x] Tested with mutter 42

@ofborg test pantheon
