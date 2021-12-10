From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor-with-extensions: init at 2.0.16
Date: Fri, 10 Dec 2021 02:43:16 +0000
Message-ID: <149935.r828389221@nixpkgs.nixlore.dev>
In-Reply-To: <149935@nixpkgs.nixlore.dev>
References: <149935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149935#pullrequestreview-828389221
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, isn't removing any extensions from the original `asciidoctor` package a breaking change? Maybe instead it should have all extensions and there should be an additional `asciidoctor-slim` package without them? :/
