From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.abjad: init at 3.19
Date: Thu, 16 Nov 2023 09:21:18 +0000
Message-ID: <254114.c1814067424@nixpkgs.nixlore.dev>
In-Reply-To: <254114@nixpkgs.nixlore.dev>
References: <254114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254114#issuecomment-1814067424
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, figured it out: one test failed on 3.11 that I forgot to remove. I don't know if this is an idiomatic way to disable tests for a specific version of python, so I would appreciate some feedback on that front. I have also now (I think?) successfully managed to patch the code to point directly to the binary. Other than that, pending `ofborg-eval`, I think everything is ready to go.
