From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: rework runCommand' into runCommandWith && expose
Date: Sun, 28 Feb 2021 19:55:42 +0000
Message-ID: <114694.c787511972@nixpkgs.nixlore.dev>
In-Reply-To: <114694@nixpkgs.nixlore.dev>
References: <114694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114694#issuecomment-787511972
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably remove `runCommandInStdenvLocal` due to a similar rationale as `runCommandCCLocal`.
