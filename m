From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Tue, 10 Sep 2024 17:44:59 +0000
Message-ID: <137168.c2341585065@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-2341585065
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is a good idea to define a base set of modules.

For some reason the set of necessary modules for evaluation != the set of modules needed for a proper system. Or rather, the minimal set of modules for evaluation.
