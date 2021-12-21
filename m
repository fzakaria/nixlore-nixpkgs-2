From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] sage: assume fonttools DeprecationWarnings are expected for now
Date: Tue, 21 Dec 2021 21:32:00 +0000
Message-ID: <151635.c999107477@nixpkgs.nixlore.dev>
In-Reply-To: <151635@nixpkgs.nixlore.dev>
References: <151635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151635#issuecomment-999107477
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `padics.py` failure is intermittent (https://trac.sagemath.org/ticket/33003). It might be related to the cysignals update we did recently (#149028); if that's the case, it could be fixed by the package update in #151643. Tests pass otherwise.
