From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update math classes
Date: Fri, 09 Jul 2021 16:01:30 +0000
Message-ID: <129766.c877289905@nixpkgs.nixlore.dev>
In-Reply-To: <129766@nixpkgs.nixlore.dev>
References: <129766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129766#issuecomment-877289905
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48 The unfortunate need to keep using the old math-class version for compilers <= 8.10 is because of the change to using `lia` instead of `omega` [here](https://github.com/coq-community/math-classes/blob/b94b24aa387abb90740acf7cc24286bf27d0fb50/theory/monoid_normalization.v#L76). Perhaps one should use something else than `lia` to keep backwards compatibility?  Or is it better to forge ahead and only support old coq versions with old library versions?
