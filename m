From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bee and bee-clef systemd units contain unpatched paths
Date: Sun, 21 Feb 2021 19:49:20 +0000
Message-ID: <113697.c782914747@nixpkgs.nixlore.dev>
In-Reply-To: <113697@nixpkgs.nixlore.dev>
References: <113697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113697#issuecomment-782914747
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse i have added a feature to the module to start `n` bee instances (the proper way to scale up the bee service, due to architectural reasons). so, i have ended up *not* using the upstream .service file, because i dynamically generate multiple services called `bee-n`.

draft PR: https://github.com/NixOS/nixpkgs/pull/113940

i don't yet have a clear perspective what these all mean in the context of running the service as a user service.
