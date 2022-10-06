From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 04:09:59 +0000
Message-ID: <189539.c1269283525@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1269283525
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also going to note that I'm investigating the cause of the issue where v1 lockfiles don't work well with npm versions that default to v2 -- I have a workaround that I can push either way, but I'd like to fix it upstream too so it isn't needed.

(Reconsidering marking this as ready, considering I only realized this might not be an issue after all after I marked it as ready. Going to draft it till I iron it out, shouldn't take too long.)
