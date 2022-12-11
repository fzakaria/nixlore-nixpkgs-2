From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many font derivations broken due to fetchzip interface change
Date: Sun, 11 Dec 2022 17:04:56 +0000
Message-ID: <204925.c1345606412@nixpkgs.nixlore.dev>
In-Reply-To: <204925@nixpkgs.nixlore.dev>
References: <204925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204925#issuecomment-1345606412
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages marked "build output not deterministic" are actually all unrelated to fetchzip.
The non-determinism is coming from the gzip, of course.
