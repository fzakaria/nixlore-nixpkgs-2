From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Mon, 27 Jun 2022 07:00:02 +0000
Message-ID: <165188.c1166956060@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1166956060
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried reproducing the error after upgrading to 21.11, it still persists on Intel+Nvidia (also considering 1.20.13 downgrade). 

The fun part, it works quite nice on my fellow's Pop!_OS-running AMDGPU+Nvidia, yet on NixOS it strangely crashes. I'll also try running the PR on AMD-based system later and write about my results.
