From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: apply gcc PR 96796 to avoid cycling on certain subreg reloads
Date: Tue, 03 Nov 2020 08:35:32 +0000
Message-ID: <102518.c720976998@nixpkgs.nixlore.dev>
In-Reply-To: <102518@nixpkgs.nixlore.dev>
References: <102518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102518#issuecomment-720976998
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a dumb question, but is this needed too early in the bootstrap sequence to use fetchpatch on https://gcc.gnu.org/git/?p=gcc.git;a=patch;h=6001db79c477b03eacc7e7049560921fb54b7845

No, unfortunately that doesn't work. Also see the earlier comment in the derivation (which is too far up to see in the GitHub changes view).
