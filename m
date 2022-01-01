From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: 0.15.0 -> 0.18.1
Date: Sat, 01 Jan 2022 22:22:29 +0000
Message-ID: <151921.c1003628370@nixpkgs.nixlore.dev>
In-Reply-To: <151921@nixpkgs.nixlore.dev>
References: <151921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151921#issuecomment-1003628370
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add `platforms = platforms.linux;` in your meta block?
Since this is not building on Darwin platforms.
