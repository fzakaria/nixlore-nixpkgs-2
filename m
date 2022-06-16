From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.schwifty: init at 2022.6.0
Date: Thu, 16 Jun 2022 22:05:49 +0000
Message-ID: <177025.c1158178965@nixpkgs.nixlore.dev>
In-Reply-To: <177025@nixpkgs.nixlore.dev>
References: <177025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177025#issuecomment-1158178965
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I decided to just include pytest-cov under checkInputs instead of patching its usage, as feels easier to maintain this way. Hope that makes sense.

The coverage doesn't add value for us. A lot of the Python people here remove everything related to the coverage but ultimately its the maintainer's call.
