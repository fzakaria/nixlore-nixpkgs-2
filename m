From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glob-cpp: init at 0.0.1
Date: Mon, 19 Dec 2022 21:39:52 +0000
Message-ID: <206482.c1358419143@nixpkgs.nixlore.dev>
In-Reply-To: <206482@nixpkgs.nixlore.dev>
References: <206482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206482#issuecomment-1358419143
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not how we work at Nixpkgs. Tests are valuable. Indeed, many package sets (like Python libraries) are tested by default, being the `doCheck = false;` a documented exception.

There is no reason to be afraid of losing extra processor cycles for testing. This was already a weak argument in the times of single-core 32-bit Pentium - after all, a bad software running in such a slow machine is a waste of time and money; it is better to lose time testing that losing time in production setting.
