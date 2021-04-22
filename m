From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 19:14:14 +0000
Message-ID: <120220.c825116998@nixpkgs.nixlore.dev>
In-Reply-To: <120220@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#issuecomment-825116998
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the same when working on error messages on `mk-python-derivation.nix` in https://github.com/NixOS/nixpkgs/pull/102613  (e.g. https://github.com/NixOS/nixpkgs/commit/2a1f172184741709f645905c21d66cb32e466e8d) and chose to just use the `pname`. To me that seems "good enough". Yes, it will be confusing at times, but in my opinion better than nothing. Otherwise replace the "flake8" there with "\<your package>".
