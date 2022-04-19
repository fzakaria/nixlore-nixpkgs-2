From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: gate darwin workarounds behind stdenv.isDarwin to make life on linux easier
Date: Tue, 19 Apr 2022 18:22:33 +0000
Message-ID: <169331.c1102952485@nixpkgs.nixlore.dev>
In-Reply-To: <169331@nixpkgs.nixlore.dev>
References: <169331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169331#issuecomment-1102952485
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer patching only those that are affected as well, however, I know there are those that have a different view. Their view is to apply it for everyone because that way you can detect easily when a patch does not apply anymore and it will more likely be fixed.
