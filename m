From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Thu, 03 Dec 2020 13:55:13 +0000
Message-ID: <105783.c738008692@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-738008692
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split repos are a cool thing but, until Flakes are out of beta, they are a pain to deal with and having them in Nixpkgs would be more convenient in any case.

If the user was on stable and wanted fast updating addons, they could just use a fresher source like nixos-unstable or any separate, fresher repo.

I don't think it'd hurt to include addons in Nixpkgs.

Another consideration I'd like to add is where addons are fetched from. Should we just download the xpis from addons.mozilla.org or should we try to build from source (or both?).
