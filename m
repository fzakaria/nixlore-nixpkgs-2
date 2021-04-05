From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run time closure of duplicity includes mesa drivers
Date: Mon, 05 Apr 2021 18:58:43 +0000
Message-ID: <118410.c813577267@nixpkgs.nixlore.dev>
In-Reply-To: <118410@nixpkgs.nixlore.dev>
References: <118410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118410#issuecomment-813577267
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This confuses me. The dependent will not create a propagated-build-inputs, unless it also declares propagatedBuildInputs.

Then I was also confused, sorry.  This behavior sounds great, actually.  If we move python away from propagatedBuildInputs, then this issue will be automatically gone.
