From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: adding runtimeId to hooks for fsproj
Date: Thu, 10 Oct 2024 11:33:18 +0000
Message-ID: <248650.c2404846774@nixpkgs.nixlore.dev>
In-Reply-To: <248650@nixpkgs.nixlore.dev>
References: <248650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248650#issuecomment-2404846774
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also add a check if $project points to a folder, to check if that folder contains csproj or fsproj files. This will match dotnet's logic.

Are there any examples of something pointing at a directory?  I thought it would always be either a solution or project file.

Perhaps it would be better to reverse the check and do it when the target is _not_ a solution?
