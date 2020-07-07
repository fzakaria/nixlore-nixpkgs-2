From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: fix emojis with penultimate enabled
Date: Tue, 07 Jul 2020 14:37:58 +0000
Message-ID: <92571.c654909307@nixpkgs.nixlore.dev>
In-Reply-To: <92571@nixpkgs.nixlore.dev>
References: <92571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92571#issuecomment-654909307
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuelgrf The fontconfig configuration used for penultimate does not contain an emoji type. That is why the default fontconfig configuration is used default in nixos. Penultimate is likely to be removed soon as well.
