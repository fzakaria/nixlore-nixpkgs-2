From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 18:49:00 +0000
Message-ID: <120220.c825099448@nixpkgs.nixlore.dev>
In-Reply-To: <120220@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#issuecomment-825099448
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If 'flake8' provides executables that need to be available during run-time, pass makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ flake8 ]}" ];

This one is tricky, we don't actually know what the attribute name of the derivation named 'flake8', and I'm not sure how to word this otherwise.
