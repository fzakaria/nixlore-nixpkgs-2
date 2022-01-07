From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2021.11.02 -> 2022.01.03
Date: Fri, 07 Jan 2022 00:14:08 +0000
Message-ID: <153770.c1007034478@nixpkgs.nixlore.dev>
In-Reply-To: <153770@nixpkgs.nixlore.dev>
References: <153770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153770#issuecomment-1007034478
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI @willcohen, I made a commit on clojure-lsp master adding the :api :exit-on-errors to suppress most fails, but there is one test still that doesn't makes sense since it needs the classpath scan
