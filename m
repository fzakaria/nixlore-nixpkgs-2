From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.spyder_3: drop
Date: Wed, 23 Jun 2021 11:27:37 +0000
Message-ID: <127846.c866756481@nixpkgs.nixlore.dev>
In-Reply-To: <127846@nixpkgs.nixlore.dev>
References: <127846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127846#issuecomment-866756481
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes needed for spyder4 compatibility came from here: https://github.com/CadQuery/CQ-editor/pull/195

That didn't apply cleanly so I wrote that patch myself.

Regarding CQ-editor v0.2, that version replaces pythonocc with OCP, which we don't have in nixpkgs. I do have it in a flake, which I think is the more appropriate place for it: https://github.com/marcus7070/cq-flake

Are you using CQ or is this just housekeeping?
