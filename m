From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run time closure of duplicity includes mesa drivers
Date: Sun, 04 Apr 2021 11:33:02 +0000
Message-ID: <118410.c813017540@nixpkgs.nixlore.dev>
In-Reply-To: <118410@nixpkgs.nixlore.dev>
References: <118410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118410#issuecomment-813017540
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding outputs = [ "out" "dev" ]; to duplicity breaks the python wrapper.

This was noticed in the past with if I recall correctly requests and some other packages. A work-around is to use `pythonPath` instead of `propagatedBuildInputs`.
