From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.arrow: 1.0.3 -> 1.1.0
Date: Sun, 02 May 2021 12:13:27 +0000
Message-ID: <121481.c830800180@nixpkgs.nixlore.dev>
In-Reply-To: <121481@nixpkgs.nixlore.dev>
References: <121481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121481#issuecomment-830800180
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at @r-rmcgibbo's failed builds. Some of them are requiring arrow's older version zero release. Thus, either those packages should be updated or should be using the `2.nix` derivation.
