From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run time closure of duplicity includes mesa drivers
Date: Mon, 05 Apr 2021 18:21:35 +0000
Message-ID: <118410.c813556369@nixpkgs.nixlore.dev>
In-Reply-To: <118410@nixpkgs.nixlore.dev>
References: <118410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118410#issuecomment-813556369
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. https://github.com/NixOS/nixpkgs/pull/102613#discussion_r518265183. It could use a PR.
2. https://github.com/NixOS/nixpkgs/pull/102613
3. This confuses me. The dependent will not create a `propagated-build-inputs`, unless it also declares `propagatedBuildInputs`.

I should write out once how things work now and what should change.
