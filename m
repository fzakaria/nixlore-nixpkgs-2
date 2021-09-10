From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Fri, 10 Sep 2021 11:15:55 +0000
Message-ID: <119110.c916826422@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-916826422
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin the problem with that change is that this is currently not allowed in nixpkgs as you can also see by the PR checks failing. We're still thinking about how to progress as putting these huge files in here is not a good solution either. You can read more about it at https://nixos.wiki/wiki/Import_From_Derivation. You can use this locally and it's probably the best solution in that case. The problem is that this needs to build at evaluation time as far as I understand and that makes evaluation even slower. There is some work at allowing this as far as I remember but it's not done yet.
