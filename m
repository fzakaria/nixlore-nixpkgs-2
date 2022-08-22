From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacc: 7.0.10 -> 7.0.12
Date: Mon, 22 Aug 2022 10:17:43 +0000
Message-ID: <183392.c1222149558@nixpkgs.nixlore.dev>
In-Reply-To: <183392@nixpkgs.nixlore.dev>
References: <183392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183392#issuecomment-1222149558
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny - I've asked @invokesus to comment further as he originally created the patch. I suspect it may be intentional that javacc should expect to find java in the runtime PATH but I don't have the entire context. One solution may be to _append_ the jdk currently listed as a nativeBuildInput to the runtime PATH so that the user can still override the choice of java.
