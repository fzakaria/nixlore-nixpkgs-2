From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mautrix-telegram fails to start on nixos-21.05
Date: Tue, 24 Aug 2021 19:22:47 +0000
Message-ID: <135583.c904911646@nixpkgs.nixlore.dev>
In-Reply-To: <135583@nixpkgs.nixlore.dev>
References: <135583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135583#issuecomment-904911646
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien First of all, I have to apologize for this, this shouldn't have happened! It seems as if I deployed the update from a branch (21.05-based) branch where I already have a newer telethon. Considering that 0.9 isn't forward-compatible, I guess the easiest workaround is to update telethon for mautrix-telegram only, correct?
