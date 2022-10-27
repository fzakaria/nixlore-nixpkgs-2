From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: ensure all derivations provide python modules
Date: Thu, 27 Oct 2022 07:02:26 +0000
Message-ID: <194205.c1293082376@nixpkgs.nixlore.dev>
In-Reply-To: <194205@nixpkgs.nixlore.dev>
References: <194205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194205#issuecomment-1293082376
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages now get a duplicate package in a closure. I guess an incorrect hook is being used.
