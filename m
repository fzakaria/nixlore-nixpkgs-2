From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Mon, 21 Jun 2021 19:30:35 +0000
Message-ID: <118340.c865289571@nixpkgs.nixlore.dev>
In-Reply-To: <118340@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#issuecomment-865289571
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah that is a good point @AndersonTorres.

OK, in that case, we should look at bumping it to `0.51.0`. Can we declare in the package definition that it should be tested within the `qmk_firmware` repo as well to ensure things are working smoothly?
