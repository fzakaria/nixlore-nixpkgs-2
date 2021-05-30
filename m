From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-merge: Allow disabling libredirect
Date: Sun, 30 May 2021 15:30:28 +0000
Message-ID: <124334.r671841596@nixpkgs.nixlore.dev>
In-Reply-To: <124334@nixpkgs.nixlore.dev>
References: <124334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124334#pullrequestreview-671841596
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, this option makes sense to me given the conversation in the other thead. I tested out building the package with and without the option set and it behaves as expected, when the pkexec redirect is disabled Sublime merge is able to run Git commands without issue in an environment with the latest version of the Nixos code.

Reviewed-by: zookatron <zookatron@users.noreply.github.com>
