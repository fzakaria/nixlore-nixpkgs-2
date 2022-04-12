From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 12 Apr 2022 08:01:44 +0000
Message-ID: <167670.c1096306497@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#issuecomment-1096306497
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * What happens when a source file is removed in the new build? It seems unavoidable that the accompanying intermediate file will be present, which is a risk, but a decent build script will only glob for source files.
>       This needs a test case.
 Yes, good Idea, I will add it
>     * In the existing test case, could you check that unmodified files aren't recompiled?

Yes.
