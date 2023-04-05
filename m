From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Wed, 05 Apr 2023 00:22:04 +0000
Message-ID: <224636.c1496761579@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#issuecomment-1496761579
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if we have user namespaces? buildFHSUserEnvBubblewrap are common

(I haven't processed all of the previous notifications, but) I just wanted to note that this isn't too often the case for HPC clusters (Aalto's "Triton" only offers setuid)...
