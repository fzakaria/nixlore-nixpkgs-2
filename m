From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce `types.anything`
Date: Fri, 04 Sep 2020 14:48:19 +0000
Message-ID: <97119.c687193949@nixpkgs.nixlore.dev>
In-Reply-To: <97119@nixpkgs.nixlore.dev>
References: <97119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97119#issuecomment-687193949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah exactly, the intention is for this type to replace `types.attrs` and `types.unspecified`, which are currently used when the type isn't known, but as mentioned they have some surprising behavior which you wouldn't expect.
