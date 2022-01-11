From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd service: fix ordering and start automatically
Date: Tue, 11 Jan 2022 17:30:05 +0000
Message-ID: <154320.c1010195782@nixpkgs.nixlore.dev>
In-Reply-To: <154320@nixpkgs.nixlore.dev>
References: <154320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154320#issuecomment-1010195782
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. This is definitely correct and the previous behaviour was not. I also recently noticed nscd started way too late.
