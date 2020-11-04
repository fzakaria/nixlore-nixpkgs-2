From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.qiskit-{aer,aqua} tests take way too long
Date: Wed, 04 Nov 2020 23:03:56 +0000
Message-ID: <102724.c722021746@nixpkgs.nixlore.dev>
In-Reply-To: <102724@nixpkgs.nixlore.dev>
References: <102724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102724#issuecomment-722021746
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I pushed #100007 to fail tests that last longer than 30 seconds. If you try to review that sometime, let me know which tests fail and I'll disable them to hopefully resolve this issue.
