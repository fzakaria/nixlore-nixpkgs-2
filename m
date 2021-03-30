From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok,borg: split doc into separate output
Date: Tue, 30 Mar 2021 00:00:43 +0000
Message-ID: <117945.c809803386@nixpkgs.nixlore.dev>
In-Reply-To: <117945@nixpkgs.nixlore.dev>
References: <117945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117945#issuecomment-809803386
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are we doing this? It makes sense to do with libraries so things that depend on them do not need to carry documentation but for end-user applications, I don't really see the point.
