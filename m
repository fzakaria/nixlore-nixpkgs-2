From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.14.0 -> 0.15.0
Date: Sun, 04 Dec 2022 15:33:01 +0000
Message-ID: <204476.c1336441289@nixpkgs.nixlore.dev>
In-Reply-To: <204476@nixpkgs.nixlore.dev>
References: <204476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204476#issuecomment-1336441289
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for catching that! Indeed it doesn't.

I assume `AudioToolbox` (and possibily `AppKit`) aren't required either? The darwin build seems to be broken for other reasons though. @marsam do you perhaps have any ideas what's the correct thing to do here regarding darwin?
