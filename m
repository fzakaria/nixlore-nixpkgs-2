From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdb2pqr: init at 3.6.1
Date: Mon, 22 May 2023 19:33:37 +0000
Message-ID: <231095.c1557830395@nixpkgs.nixlore.dev>
In-Reply-To: <231095@nixpkgs.nixlore.dev>
References: <231095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231095#issuecomment-1557830395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `pythonImportsCheck` is redundant because it passes `pytest`. Should I still check it in this case?

Yes, it should always be added. It is an extra basic check to make sure that the library is in a most basic form working.
