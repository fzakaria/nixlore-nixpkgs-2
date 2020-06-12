From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.7-apsw fails tests on 20.03
Date: Fri, 12 Jun 2020 21:08:04 +0000
Message-ID: <90097.c643483806@nixpkgs.nixlore.dev>
In-Reply-To: <90097@nixpkgs.nixlore.dev>
References: <90097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90097#issuecomment-643483806
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was looking at this right now since aspw broke buku, I check against staging and master for an aspw update but didn't think of the python-update damn ! aspw 3.32 effectively requires sqlite 3.32 otherwise tests fail.
