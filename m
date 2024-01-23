From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotube
Date: Tue, 23 Jan 2024 11:40:35 +0000
Message-ID: <200120.c1905861707@nixpkgs.nixlore.dev>
In-Reply-To: <200120@nixpkgs.nixlore.dev>
References: <200120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200120#issuecomment-1905861707
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>  Which one should we keep? I'd vote for yours since you're also taking care of Darwin (I don't have an OSX system so I can't check).

I'd also go with my PR, as the deb package has everything in the correct place by default.

I wonder why your derivation has much more patching than mine...
Edit: I see you were not using autoPatchelfHook
