From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Thu, 09 Feb 2023 07:20:06 +0000
Message-ID: <213983.c1423744058@nixpkgs.nixlore.dev>
In-Reply-To: <213983@nixpkgs.nixlore.dev>
References: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983#issuecomment-1423744058
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, `hardware.steam.enable` does that for you. You should only enable that.

You should also remove those overrides from systemPackages and use overlays rather than packageOverrides for all modifications.
