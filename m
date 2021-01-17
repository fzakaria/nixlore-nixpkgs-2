From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/multiple-outputs.sh: fallback to REMOVE if out isn't in outputs
Date: Sun, 17 Jan 2021 20:37:09 +0000
Message-ID: <109599.c761875963@nixpkgs.nixlore.dev>
In-Reply-To: <109599@nixpkgs.nixlore.dev>
References: <109599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109599#issuecomment-761875963
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is that it might break some things, and it’s hard to predict what will break if we change this now.
