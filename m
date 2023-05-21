From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope: building suggests to adding "tools" to allowUnfreePredicate
Date: Sun, 21 May 2023 19:47:46 +0000
Message-ID: <233278.c1556273876@nixpkgs.nixlore.dev>
In-Reply-To: <233278@nixpkgs.nixlore.dev>
References: <233278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233278#issuecomment-1556273876
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tools is the name of that package in the Android SDK, however, I can change the derivation's name to something like androidenv-tools, and if it doesn't break anything I'll create the PR, but first you need to confirm this is what you are asking here.

If some code relies on the `pname`, you might want to add `meta.mainProgram = "tools"` or something, to keep `lib.getExe androidDerivationThingy` working after changing `pname`.
