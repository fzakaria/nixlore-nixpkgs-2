From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_{15,16,git}.libcxxabi: fix build on Darwin
Date: Sat, 26 Aug 2023 10:12:02 +0000
Message-ID: <251255.c1694249549@nixpkgs.nixlore.dev>
In-Reply-To: <251255@nixpkgs.nixlore.dev>
References: <251255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251255#issuecomment-1694249549
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, you are right, I misread the CI checks, my sincere apologies. I will revert this and revert the original PR that seems to create issues on Darwin.
