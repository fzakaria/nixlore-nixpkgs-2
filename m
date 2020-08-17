From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.qiskit-aer fails if you have too many cores
Date: Mon, 17 Aug 2020 20:42:58 +0000
Message-ID: <95527.c675104126@nixpkgs.nixlore.dev>
In-Reply-To: <95527@nixpkgs.nixlore.dev>
References: <95527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95527#issuecomment-675104126
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer forgot to comment earlier, drafted it in my head...

I cross-posted this issue to https://github.com/Qiskit/qiskit-aer/issues/892. I wanted to push #95713 for you to build against to know if the error was still in that version vs trying to fix an older version. From a quick glance it probably is, but just curious.

If it's still erroring, I'll just disable the relevant tests, it should be pretty thoroughly tested without those specific ones.
