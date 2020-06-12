From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage: do not add `checkInputs` to PYTHONPATH until checkPhase
Date: Fri, 12 Jun 2020 22:32:57 +0000
Message-ID: <90131.c643508527@nixpkgs.nixlore.dev>
In-Reply-To: <90131@nixpkgs.nixlore.dev>
References: <90131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90131#issuecomment-643508527
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose one can call `findInputs` again, but yes if we could go straight to tests in a separate derivation, that would be **awesome**.
