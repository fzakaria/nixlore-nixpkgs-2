From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: 0.9.1 -> 0.9.2
Date: Thu, 15 Apr 2021 06:44:21 +0000
Message-ID: <119447.c820161114@nixpkgs.nixlore.dev>
In-Reply-To: <119447@nixpkgs.nixlore.dev>
References: <119447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119447#issuecomment-820161114
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * yacc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

@rmcgibbo There is no `yacc` in `buildInputs`.

Correcting that in https://github.com/jtojnar/nixpkgs-hammering/pull/104.
