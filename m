From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openafs: drop 1.6; init 1.9
Date: Tue, 17 Nov 2020 15:07:58 +0000
Message-ID: <103860.c728990251@nixpkgs.nixlore.dev>
In-Reply-To: <103860@nixpkgs.nixlore.dev>
References: <103860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103860#issuecomment-728990251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are re-introducing the server output. This leads to broken binaries in 1.8, as the path to the salvage binary is compiled into `bos` and `bosserver` binaries. Did you verify that this works in 1.9 or did you base your derivation on and older version?

I only tested the client part.
