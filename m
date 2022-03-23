From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.18
Date: Wed, 23 Mar 2022 14:02:36 +0000
Message-ID: <164320.c1076412777@nixpkgs.nixlore.dev>
In-Reply-To: <164320@nixpkgs.nixlore.dev>
References: <164320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164320#issuecomment-1076412777
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to be a bit careful about bumping the defaults here - the X509 changes aren't necessarily easy to bump everything to wholesale (they broke a lot of kubernetes tests for example), and should be fixed in go 1.18.1 (https://github.com/golang/go/issues/41682#issuecomment-1072695832)
