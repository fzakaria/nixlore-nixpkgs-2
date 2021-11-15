From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Mon, 15 Nov 2021 19:27:23 +0000
Message-ID: <145752.c969244023@nixpkgs.nixlore.dev>
In-Reply-To: <145752@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#issuecomment-969244023
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a good fit for 21.11 due to the loop kwarg deprecation breaking lots of libraries. Updating all of them will be a pain.
