From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.7.3 -> 3.9.1
Date: Tue, 15 Sep 2020 21:28:27 +0000
Message-ID: <97266.c692989470@nixpkgs.nixlore.dev>
In-Reply-To: <97266@nixpkgs.nixlore.dev>
References: <97266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97266#issuecomment-692989470
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one build failure with this PR seems to be changes within the library to support binary types in binary formats not being implemented on nix's side.  This is literally my fault, (as I was the one who implemented this in the json library).

I'll submit a PR to nix to try to fix this.
