From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: outsource component tests
Date: Sat, 15 Jan 2022 09:26:00 +0000
Message-ID: <155060.c1013650282@nixpkgs.nixlore.dev>
In-Reply-To: <155060@nixpkgs.nixlore.dev>
References: <155060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155060#issuecomment-1013650282
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 sounds reasonable. the new tests are creating 600 fresh copies of the home-assistant derivation, and ~300kB of allocs in eval for going through all that machinery each time seems pretty realistic.
