From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: apply gcc PR 96796 to avoid cycling on certain subreg reloads
Date: Mon, 02 Nov 2020 20:44:06 +0000
Message-ID: <102518.c720713831@nixpkgs.nixlore.dev>
In-Reply-To: <102518@nixpkgs.nixlore.dev>
References: <102518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102518#issuecomment-720713831
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a dumb question, but is this needed too early in the bootstrap sequence to use fetchpatch on https://gcc.gnu.org/git/?p=gcc.git;a=patch;h=6001db79c477b03eacc7e7049560921fb54b7845
