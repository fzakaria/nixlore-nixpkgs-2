From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Staging next
Date: Fri, 30 Oct 2020 18:21:40 +0000
Message-ID: <101207.c719720475@nixpkgs.nixlore.dev>
In-Reply-To: <101207@nixpkgs.nixlore.dev>
References: <101207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101207#issuecomment-719720475
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libical test failures are due to the tzdata bump in 8904ce243aa885e0295610bd4e1dc7ca293e8919. Basically, the tests need updating. https://github.com/libical/libical/issues/449
