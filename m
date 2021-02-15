From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages: enable mingwSupport in base build
Date: Mon, 15 Feb 2021 08:59:56 +0000
Message-ID: <113146.c779069564@nixpkgs.nixlore.dev>
In-Reply-To: <113146@nixpkgs.nixlore.dev>
References: <113146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113146#issuecomment-779069564
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is needed to compile wine DLLs in the windows PE format, probably to appeal anti-cheat ~mal~software?
Can you put the reason for this change in the commit message?

Interestingly, the closure size is actually decreasing with this change. Is this the result of stripping?
