From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teleport: 11.3.4 -> 12.0.2, reintroduce teleport_11
Date: Tue, 07 Mar 2023 13:11:14 +0000
Message-ID: <217852.c1458146456@nixpkgs.nixlore.dev>
In-Reply-To: <217852@nixpkgs.nixlore.dev>
References: <217852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217852#issuecomment-1458146456
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @takeda ,

I'm terribly sorry about this! The upstream fix for the web assets made it into 11.3.4, but not 12.0.2 (which we packaged up here) - it was only made available in 12.0.3 onwards.

In any case, I've opened a PR to fix: https://github.com/NixOS/nixpkgs/pull/219971 .
