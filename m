From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: Added package prometheus-slurm-exporter
Date: Thu, 11 Feb 2021 18:15:39 +0000
Message-ID: <112010.c777690103@nixpkgs.nixlore.dev>
In-Reply-To: <112010@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010#issuecomment-777690103
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried figuring out what the nixos test infrastructure is today and have come to the conclusion that it is a set of system integration tests run after the package builds are complete, rather than something which augments the checkPhase. Am I correct in this understanding?
> 
> Put in other words: It will not make a Slurm cluster be available during the checkPhase. Rather, its something that can be added instead of the checkPhase.

Correct.
