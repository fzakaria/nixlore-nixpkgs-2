From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run `julia` from within `vscode-fhs`
Date: Fri, 24 Feb 2023 04:32:33 +0000
Message-ID: <217919.c1442796511@nixpkgs.nixlore.dev>
In-Reply-To: <217919@nixpkgs.nixlore.dev>
References: <217919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217919#issuecomment-1442796511
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this being caused by the use of `autoPatchelfHook`? I am on unstable although both of my channels follow unstable. Does `julia` have some special casing that needs to be done unlike other binaries? I could try to manually look for build inputs that would satisfy the libraries needed if that would help
