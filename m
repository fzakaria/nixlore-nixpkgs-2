From: "IceCodeNew" <IceCodeNew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl: Support `no-deprecated` & `no-tests`
Date: Mon, 11 Jul 2022 15:53:30 +0000
Message-ID: <180611.c1180582530@nixpkgs.nixlore.dev>
In-Reply-To: <180611@nixpkgs.nixlore.dev>
References: <180611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180611#issuecomment-1180582530
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the reason for disabling the tests, just a faster build?

Yes.
May I ask if there is a standard for what options are encouraged to be included in the nix formula, and what are not?
As the upstream has already left those options, It is not strange that someday the nix users will have asked for every single option to be tunable in the nix formula, right?
But such a complicated formula does not sound right to me. Am I abusing the nixpkgs repo?
