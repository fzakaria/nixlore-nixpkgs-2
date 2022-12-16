From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 16 Dec 2022 10:48:52 +0000
Message-ID: <188002.c1354544693@nixpkgs.nixlore.dev>
In-Reply-To: <188002@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#issuecomment-1354544693
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case we could ignore duplicates instead of throwing, if they have the same source. That can be done in a follow-up PR though since it wouldn't change the module's interface.
