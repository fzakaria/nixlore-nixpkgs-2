From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: 0.20.31 -> 0.20.32
Date: Tue, 08 Nov 2022 16:46:09 +0000
Message-ID: <199882.c1307514761@nixpkgs.nixlore.dev>
In-Reply-To: <199882@nixpkgs.nixlore.dev>
References: <199882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199882#issuecomment-1307514761
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@equirosa Checking the code from Rare, it seems the latest version (Magnolia Catnip, 1.9.3) is relying on legendary 0.20.30 (as seen from the error), but 2 days ago they updated it to contemplate this new version. So, the best thing would be creating a patch for the requirements or use something like `pythonRelaxDeps` for `legendary-gl` specifically (this on Rare).
