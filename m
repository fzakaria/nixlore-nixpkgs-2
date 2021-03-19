From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Handle template overrides
Date: Fri, 19 Mar 2021 08:17:12 +0000
Message-ID: <115549.c802641437@nixpkgs.nixlore.dev>
In-Reply-To: <115549@nixpkgs.nixlore.dev>
References: <115549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115549#issuecomment-802641437
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix is not obvious to me. I think we should revert that commit and reopen a PR with the desired functionality and an implementation that does not break `nixos-container start`, possibly. #116823

What do you think?
