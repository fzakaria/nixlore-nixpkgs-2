From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: fix impurity
Date: Wed, 04 May 2022 20:50:46 +0000
Message-ID: <171480.c1117927091@nixpkgs.nixlore.dev>
In-Reply-To: <171480@nixpkgs.nixlore.dev>
References: <171480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171480#issuecomment-1117927091
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/171027 for prior art. The way it's done here might be better since it's not based on a static list of dependencies someone some day compiled. What do you think @trofi?

To make it more generic, could also include .dll and .dylib maybe, although that may not be relevant here :)
