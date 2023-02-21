From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 21 Feb 2023 12:37:48 +0000
Message-ID: <102547.c1438410657@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1438410657
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

realtime audio seems to be broken on a recent version of nixpkgs, anyone have issues with stuttering etc?

no threads started by apps are realtime (for example firefox), usually there's one for the audio thread, interestingly rtkit says there's about 17 threads, but I only see 3.
