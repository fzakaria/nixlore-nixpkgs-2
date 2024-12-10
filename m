From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: outsource component tests
Date: Tue, 10 Dec 2024 05:18:08 +0000
Message-ID: <155060.c2530425559@nixpkgs.nixlore.dev>
In-Reply-To: <155060@nixpkgs.nixlore.dev>
References: <155060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155060#issuecomment-2530425559
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda People don't look into why the build counts are high, PRs are just asked to redirect to staging.
Artificially inflating build counts by several hundred results in workflow changes downstream.

You might take that into account when working on home-assistant in particular, but others don't when working on other related packages.
