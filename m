From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: Add postInstall option
Date: Tue, 18 May 2021 10:22:57 +0000
Message-ID: <123469.c843049939@nixpkgs.nixlore.dev>
In-Reply-To: <123469@nixpkgs.nixlore.dev>
References: <123469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123469#issuecomment-843049939
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The robot failed to build because the package is nonfree of course. With the default `postInstall`, the derivation will not significantly change so there is no risk of introducing new build failures.
