From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: adding runtimeId to hooks for fsproj
Date: Sat, 12 Aug 2023 10:09:07 +0000
Message-ID: <248650.r1574993776@nixpkgs.nixlore.dev>
In-Reply-To: <248650@nixpkgs.nixlore.dev>
References: <248650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248650#pullrequestreview-1574993776
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You can also add a check if `$project` points to a folder, to check if that folder contains csproj or fsproj files. This will match dotnet's logic.

Reviewed-by: mdarocha <mdarocha@users.noreply.github.com>
