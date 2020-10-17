From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.0.2 -> 2.0.7, eliminate risky alias scheme
Date: Sat, 17 Oct 2020 08:34:09 +0000
Message-ID: <94913.c710775787@nixpkgs.nixlore.dev>
In-Reply-To: <94913@nixpkgs.nixlore.dev>
References: <94913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94913#issuecomment-710775787
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> To be fair, maybe rerunning full Quicklisp update will give us versions that survive 2.0.7 no worse than the current ones work with 2.0.1. I hope so, but I fail to get around to checking it…
>
>Are there any docs or pointers relating to how to perform such an update and evaluate its success?

lisp-modules directory contains a minimalistic readme; the list of systems in the txt file can be edited to pick what is packaged.

I would recommend updating the version of quicklisp package and using SBCL 2.0.7, as 2.0.8 has enabled a check that some systems failed and might still fail (specifically promoted :type integer :initform nil to a full warning)

Dunno, maybe if I have already written off a block of time as «mainly NixCon» I should declare a breakout room for Finally Doing This at NixCon Hackday tomorrow… are you interested to chat about this in that format (and hopefully get the things to converge in the process)? I guess this, Nyxt, and checking Aarch64 status of SBCL could be done…
