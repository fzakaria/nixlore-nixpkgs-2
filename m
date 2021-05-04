From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fosspay: init at unstable-2020-12-02
Date: Tue, 04 May 2021 00:27:11 +0000
Message-ID: <119750.c831616552@nixpkgs.nixlore.dev>
In-Reply-To: <119750@nixpkgs.nixlore.dev>
References: <119750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119750#issuecomment-831616552
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice update! A few notes:
- I would guess your `postgresql` issue is likely resolved by specifying the socket in the connection string
- at some point before we merge this you should take a look at https://github.com/NixOS/nixpkgs/issues/121293
