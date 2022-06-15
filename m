From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmXX-ce: add sourcesPath parameter
Date: Wed, 15 Jun 2022 21:05:18 +0000
Message-ID: <168908.c1156937863@nixpkgs.nixlore.dev>
In-Reply-To: <168908@nixpkgs.nixlore.dev>
References: <168908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168908#issuecomment-1156937863
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada As a followup, putting the same in environment.systemPackages on darwin fails as well. Is there a way I'm missing to bypass the installCheckPhase on darwin via a passed argument, or would that require actually modifying mkGraal itself? (I'm perhaps optimistically assuming it's building fine and just breaking on the check. If there's not a way, I can try adding that as a potential variable to see if that resolves the issue.)
