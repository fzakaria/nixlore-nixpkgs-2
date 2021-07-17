From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 17 Jul 2021 09:45:21 +0000
Message-ID: <129506.c881869041@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-881869041
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: I don't think we should be doing these fixes/workarounds (depends on perspective) around the stdenv changes at all, because after all #127736 **should** have been a fully *backwards-compatible* change. If this is breaking *anything* I'd revert #127736 altogether and give it more time/people to review the changes (and maybe adding a dedicated Hydra jobset to make absolutely sure *nothing* breaks), since they're pretty fundamental.
