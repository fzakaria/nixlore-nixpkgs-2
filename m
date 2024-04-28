From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 28 Apr 2024 17:31:05 +0000
Message-ID: <224881.c2081564632@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#issuecomment-2081564632
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@williamvds Understandable. Struggling with the same.

I planned to get back to reviewing it this afternoon, but I'll hold off. Please do ping me (here or elsewhere) if/when you feel like picking it back up.

For my own reference: should I also hold queries on your resholve-specific thoughts/observations? 

For a concrete example, you left a well-observed comment about all scripts in one solution having a shared namespace (leading to a function in one obscuring an external executable in others). One of my TODOs regardless of this PR's status is to double-check whether I documented that behavior and reflect on whether it just needs documenting or is a footgun I should rework.

I like getting fresher perspectives--but it's not worth undermining your ability to get a healthy amount of separation.
