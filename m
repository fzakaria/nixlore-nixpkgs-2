From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interrupt in command substitution exits interactive bash
Date: Wed, 21 Oct 2020 16:43:23 +0000
Message-ID: <101183.c713708353@nixpkgs.nixlore.dev>
In-Reply-To: <101183@nixpkgs.nixlore.dev>
References: <101183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101183#issuecomment-713708353
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be triggered by direnv (https://github.com/direnv/direnv/issues/627) but it can only be solved in bash.
