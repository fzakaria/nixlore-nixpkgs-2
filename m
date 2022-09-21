From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Wed, 21 Sep 2022 14:06:25 +0000
Message-ID: <162137.c1253763922@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1253763922
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds right, plus this lines up with @reckenrode's theory. Switching to the system allocator should fix it.
