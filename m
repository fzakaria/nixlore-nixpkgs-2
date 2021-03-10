From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave.pkgs.sparsersb: remove librsb null override, unbreak
Date: Wed, 10 Mar 2021 22:05:43 +0000
Message-ID: <115838.c796201013@nixpkgs.nixlore.dev>
In-Reply-To: <115838@nixpkgs.nixlore.dev>
References: <115838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115838#issuecomment-796201013
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not gotten package tests working correctly yet.

sparsersb uses some sparse matrices which are written to files that I have not located yet. I need to see how to generate them. But, this PR will allow people to start using sparsersb inside a wrapped octave environment.
