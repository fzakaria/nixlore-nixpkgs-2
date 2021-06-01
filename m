From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapBintoolsWith: fix dynamic linker path on NetBSD
Date: Tue, 01 Jun 2021 02:21:35 +0000
Message-ID: <124499.c851758191@nixpkgs.nixlore.dev>
In-Reply-To: <124499@nixpkgs.nixlore.dev>
References: <124499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124499#issuecomment-851758191
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry I saw this and forgot. I was thinking it might be advantageous to move some of this logic to the callsites but I am not sure how well it will work. Maybe I'll make a PR.  Most important by far is we have this functionality :).
