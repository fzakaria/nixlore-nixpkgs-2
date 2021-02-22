From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: Factor out version specific attrs
Date: Mon, 22 Feb 2021 18:08:49 +0000
Message-ID: <113796.c783565121@nixpkgs.nixlore.dev>
In-Reply-To: <113796@nixpkgs.nixlore.dev>
References: <113796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113796#issuecomment-783565121
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've shrunk down the PR a bit now that `or-tools` can use the same version of `abseil-cpp` as everything else. Should I get rid of the older version of `abseil-cpp` (`20200225`) that's not being used in Nixpkgs anymore?
