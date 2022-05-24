From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce: convert old aliases to throws, and remove old throws
Date: Tue, 24 May 2022 14:42:57 +0000
Message-ID: <174277.c1136021582@nixpkgs.nixlore.dev>
In-Reply-To: <174277@nixpkgs.nixlore.dev>
References: <174277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174277#issuecomment-1136021582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not these be converted to `throw`s first? Otherwise people might not have even noticed that they were using aliases.
