From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] igraph: 0.9.4 -> 0.9.5
Date: Wed, 17 Nov 2021 07:27:41 +0000
Message-ID: <145592.r808207436@nixpkgs.nixlore.dev>
In-Reply-To: <145592@nixpkgs.nixlore.dev>
References: <145592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145592#pullrequestreview-808207436
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SkyTemple works fine after this change (tested script debugger which I know uses igraph).

Packages other than Cozy build. For Cozy I have the following issue.

    ERROR: Could not find a version that satisfies the requirement python-igraph<1.0,>=0.7.1 (from cozy) (from versions: none)
    ERROR: No matching distribution found for python-igraph<1.0,>=0.7.1
