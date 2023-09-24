From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferm: use finalAttrs
Date: Sun, 24 Sep 2023 12:09:19 +0000
Message-ID: <257072.c1732556661@nixpkgs.nixlore.dev>
In-Reply-To: <257072@nixpkgs.nixlore.dev>
References: <257072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257072#issuecomment-1732556661
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a particular reason for this?

finalAttrs is great for some use-cases but it also comes with a significant performance overhead last time I checked.
