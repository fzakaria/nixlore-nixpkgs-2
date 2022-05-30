From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cln: fix build on darwin"
Date: Mon, 30 May 2022 21:11:54 +0000
Message-ID: <175027.c1141479227@nixpkgs.nixlore.dev>
In-Reply-To: <175027@nixpkgs.nixlore.dev>
References: <175027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175027#issuecomment-1141479227
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that can only be because with the previous situation those reverse-dependencies were clearly happy being fed an "empty" `cln`. This suggests that they're actually optional dependencies and perhaps the packages should be updated to not require `cln`.
