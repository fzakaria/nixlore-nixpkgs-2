From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 18:04:53 +0000
Message-ID: <239622.c1605672234@nixpkgs.nixlore.dev>
In-Reply-To: <239622@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#issuecomment-1605672234
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdarocha I see you added pkgs/development/compilers/roslyn/extended-deps.nix, but it appears to be unnecessary now.  Could it have something to do with which platform fetch-deps is run on?  Maybe I'll try to bisect it...
