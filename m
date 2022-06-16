From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 11:13:17 +0000
Message-ID: <177578.r1008882354@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#pullrequestreview-1008882354
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good so far - however, I'm personally not that involved in godot (in nixpkgs and in general). I only "duplicated" the server derivation to headless to be able to build `oh-my-git` (see #119642).

But `oh-my-git` can be built successfully with the changes. The godot editor also builds and launches a sample project.

Result of `nixpkgs-review pr 177578` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- godot
- godot-export-templates
- godot-headless
- godot-mono
- godot-mono-export-templates
- godot-mono-headless
- godot-mono-server
- godot-server
- oh-my-git
