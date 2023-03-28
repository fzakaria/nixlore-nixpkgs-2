From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] octave: 7.3.0 -> 8.1.0
Date: Tue, 28 Mar 2023 15:24:57 +0000
Message-ID: <223237.c1487105534@nixpkgs.nixlore.dev>
In-Reply-To: <223237@nixpkgs.nixlore.dev>
References: <223237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223237#issuecomment-1487105534
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know the fix is simple. I was hesitant to patch some of them (like `database`) because they have not received updates in several years, and maintenance burden should not be on us. For example, `database` had its last release in 2019 and `image-acquisition` in 2015, etc.
