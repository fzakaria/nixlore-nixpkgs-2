From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Tue, 28 Nov 2023 16:59:20 +0000
Message-ID: <217119.c1830299625@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-1830299625
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still a problem in NixOS 23.11?

Yes. This is a general issue with any binary that wants to use its capabilities but is sandboxed with bwrap
