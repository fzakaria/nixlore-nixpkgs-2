From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: adding runtimeId to hooks for fsproj
Date: Sat, 12 Aug 2023 10:23:38 +0000
Message-ID: <248650.c1675834658@nixpkgs.nixlore.dev>
In-Reply-To: <248650@nixpkgs.nixlore.dev>
References: <248650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248650#issuecomment-1675834658
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed that in other hooks we are only adding runtimeId to projects with `*.csproj`, so I have changed them to check for `*.fsproj` too
