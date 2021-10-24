From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Shells autoenable
Date: Sun, 24 Oct 2021 13:46:23 +0000
Message-ID: <142737.c950328272@nixpkgs.nixlore.dev>
In-Reply-To: <142737@nixpkgs.nixlore.dev>
References: <142737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142737#issuecomment-950328272
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one downside to this approach I can think of, is that for every newly added shell (that gains its own module), we need to remember to add the corresponding piece of code.
But since that's a pretty rare occurrence, I think it should be fine.
