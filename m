From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] block-catch: init at 0.5.1
Date: Mon, 14 Dec 2026 01:12:07 +0000
Message-ID: <580909.c7684309356@nixpkgs.nixlore.dev>
In-Reply-To: <580909@nixpkgs.nixlore.dev>
References: <580909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580909#issuecomment-7684309356
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode the Darwin build is confirmed now, not just eval-checked. This run built block-catch on aarch64-darwin, and berd (#580616, same block-catch tree as here) uses it as its Catch sidecar with tests passing: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/48929439229        
                                            
Could you have another look when you get a chance? berd is stacked on this one.
