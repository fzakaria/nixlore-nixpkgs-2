From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Mon, 28 Aug 2023 06:29:54 +0000
Message-ID: <160951.c1695096567@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#issuecomment-1695096567
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs I actually need wireguard-go in my PATH on my machine, this patch broke wg-quick for me. darwin aarch64. I didn't know of this PR and created my own, adding wireguard-go to the PATH; #251911 .

How did you test this, how certain are you that this works for wg-quick? What could I be doing wrong?
