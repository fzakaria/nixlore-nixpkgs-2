From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Fri, 14 Apr 2023 04:30:10 +0000
Message-ID: <201027.c1507909309@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1507909309
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I was thinking about very granular derivations was to allow users to save space. Artifacts that are not needed (such as if the user does not care for desktop support) could be left out with a package override without breaking any hashes.

Updating could be automated with a script.

Thoughts?
