From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 11 May 2023 21:20:14 +0000
Message-ID: <197547.c1544696543@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#issuecomment-1544696543
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @uninsane That seems like a valid use case. Could you create an issue for it?

the `mkMerge` limitations are i think well-known (but with no foreseeable direct "fix"). unless i'm not thinking in the right scope, the only new/actionable issue i can see is "`pushDownProperties` was marked private even though a single external user still depends on it". but i don't know that that's even an _issue_: i only felt compelled to say anything about it because you signaled in the code change that you'd like to hear from anyone who's using these. i assumed the code committer would then be in a position to make any relevant judgements.

if you prefer i formalize that feedback through some issue, i'm happy to do that, but i'd need guidance because i have so much less context here than you that i don't know what the substance of any issue here actually _is_.
