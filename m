From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 7.0.2 -> 7.1.0
Date: Sat, 07 Jan 2023 15:58:23 +0000
Message-ID: <209461.c1374524670@nixpkgs.nixlore.dev>
In-Reply-To: <209461@nixpkgs.nixlore.dev>
References: <209461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209461#issuecomment-1374524670
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we label this security and in need of backport? (The buffer mishandling looks definitely an annoying bug to hit, not sure if anyone allows externally controlled attributes in graphviz invocations)
