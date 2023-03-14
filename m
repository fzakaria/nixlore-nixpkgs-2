From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing: allow overriding `virtualisation.test.nodeNumber`
Date: Tue, 14 Mar 2023 21:58:36 +0000
Message-ID: <221173.c1468896709@nixpkgs.nixlore.dev>
In-Reply-To: <221173@nixpkgs.nixlore.dev>
References: <221173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221173#issuecomment-1468896709
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a pattern from before specialisations, or do specialisations not work right for your use case?
I think you'd need to disable [`inheritParentConfig`](https://search.nixos.org/options?show=specialisation.%3Cname%3E.inheritParentConfig&sort=relevance&query=specialisation).
