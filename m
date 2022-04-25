From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.35.3 -> 2.36.0
Date: Mon, 25 Apr 2022 16:20:45 +0000
Message-ID: <169223.c1108781255@nixpkgs.nixlore.dev>
In-Reply-To: <169223@nixpkgs.nixlore.dev>
References: <169223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169223#issuecomment-1108781255
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd make a patch but I can't right now -- but the fix is to add the CoreServices framework as a dependency. See how we handle adding it in callPackage; if nobody else makes a patch I'll do it when I can.
