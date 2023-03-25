From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 3.6.0 -> 3.6.1
Date: Sat, 25 Mar 2023 18:49:13 +0000
Message-ID: <223108.c1483895505@nixpkgs.nixlore.dev>
In-Reply-To: <223108@nixpkgs.nixlore.dev>
References: <223108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223108#issuecomment-1483895505
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build fish  

(Hoping it's just one of those transient failures... Otherwise, I'll probably disable the test, since in the past upstream has said that the `expect` are very latency-sensitive, and the build boxes probably don't have the best latency when building and evaluating Nixpkgs...)
