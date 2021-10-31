From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: Disallow output changes in installCheck
Date: Sun, 31 Oct 2021 13:42:23 +0000
Message-ID: <143862.c955703467@nixpkgs.nixlore.dev>
In-Reply-To: <143862@nixpkgs.nixlore.dev>
References: <143862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143862#issuecomment-955703467
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I think we should, but it's not as simple as that because we'll have to restore the permissions, as `distPhase` needs to write to outputs again. I'd like to keep it simple for now.
