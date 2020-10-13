From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: speed up build and enable system ffmpeg, libjpeg, and zlib
Date: Tue, 13 Oct 2020 13:07:14 +0000
Message-ID: <100110.c707725434@nixpkgs.nixlore.dev>
In-Reply-To: <100110@nixpkgs.nixlore.dev>
References: <100110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100110#issuecomment-707725434
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I lost track of this. Let's give this a try :)

- https://github.com/NixOS/nixpkgs/pull/100110/commits/a7cbf67a24e7079bb889f0c58314ff00e1da8397
  - That's nice, thanks :) I guess this means that Chromium won't print a stack trace anymore when it crashes, but I don't think we needed those so far.
  - One request for the next time: Could you try wrapping the body of your commit messages at 72 characters? See https://chris.beams.io/posts/git-commit/#seven-rules. The commit message is nice though :)
- https://github.com/NixOS/nixpkgs/pull/100110/commits/eb74717477bd782d202495e05afcbeefc4c26bb3
  - Reusing system libraries is obviously nice but I'm not sure yet if we can keep that commit. If this starts causing compatibility issues we might have to revert it in the future. It might also be problematic when testing the builds of the beta and dev channels.
