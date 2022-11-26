From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 26 Nov 2022 08:12:41 +0000
Message-ID: <201859.c1328003400@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328003400
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get it that we want to mark the package as insecure for runtime, but IMO this method of marking as insecure is lacking. The potential security issues will be entirely irrelevant when the tool is used during build-time only with the builds performed in a sandbox. Maybe this goes in general for build tools, but I can't back that.
