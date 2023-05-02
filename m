From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: patch in completion scripts references to environment utilities
Date: Tue, 02 May 2023 19:28:46 +0000
Message-ID: <224474.c1532030928@nixpkgs.nixlore.dev>
In-Reply-To: <224474@nixpkgs.nixlore.dev>
References: <224474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224474#issuecomment-1532030928
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk Thank you for finding it out and sorry for the trouble.

I'll revert 820dc2a56057bcc396dbddbff6be91e1cec73f6f (the commit that adds `ls` to the list. I could hardly imagine an interactive CLI environment without `ls` anyway.
