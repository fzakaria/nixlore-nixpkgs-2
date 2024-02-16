From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtcqs: init at 0.6.2
Date: Fri, 16 Feb 2024 01:15:48 +0000
Message-ID: <260371.c1947592632@nixpkgs.nixlore.dev>
In-Reply-To: <260371@nixpkgs.nixlore.dev>
References: <260371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260371#issuecomment-1947592632
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jfvillablanca all builds are still failing, please look at ofborg results and if possible test it in sandboxed environment (please see nixpkgs-review docs)
> 
> @djahandarie why do you approve PR with failed builds? Please make sure everything is correct before submitting approve.

Yes, the builds still fail. I can't seem to find what `tk` is here. I've tried adding `pkgs.tk` and `pkgs.python3Packages.tkinter` to `propagatedBuildInputs`. Ideas?
