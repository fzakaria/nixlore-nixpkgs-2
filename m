From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: fix lkl-hijack on aarch64 with gcc10+
Date: Tue, 07 Mar 2023 15:53:29 +0000
Message-ID: <220002.c1458407423@nixpkgs.nixlore.dev>
In-Reply-To: <220002@nixpkgs.nixlore.dev>
References: <220002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220002#issuecomment-1458407423
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the reason we would apply this unconditionally, when it would only be required for aarch64?
