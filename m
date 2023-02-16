From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix build blocked by deadlocked python tests
Date: Thu, 16 Feb 2023 16:35:07 +0000
Message-ID: <217247.c1436138188@nixpkgs.nixlore.dev>
In-Reply-To: <217247@nixpkgs.nixlore.dev>
References: <217247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217247#issuecomment-1436138188
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue again with https://github.com/NixOS/nixpkgs/pull/199813. 2 processes building a package each of

python310Packages.cvxpy
python311Packages.cvxpy
python310Packages.qutip
python311Packages.qutip

When i killed one, the rest are finished in minutes. Before it was stuck for 16 hours!
