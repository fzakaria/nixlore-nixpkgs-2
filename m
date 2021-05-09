From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jq: fix build by updating patch
Date: Sun, 09 May 2021 21:09:15 +0000
Message-ID: <121538.c835890334@nixpkgs.nixlore.dev>
In-Reply-To: <121538@nixpkgs.nixlore.dev>
References: <121538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121538#issuecomment-835890334
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing because https://github.com/NixOS/nixpkgs/pull/122127 is already merged now. @rmcgibbo maybe consider pinging upstream to ask them to put the downloading of deps behind a flag that can be disabled? That would prevent build failures in the future due to a change in those files.
