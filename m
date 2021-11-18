From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.15.3 -> 1.16.2
Date: Thu, 18 Nov 2021 22:50:53 +0000
Message-ID: <146543.c973357240@nixpkgs.nixlore.dev>
In-Reply-To: <146543@nixpkgs.nixlore.dev>
References: <146543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146543#issuecomment-973357240
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried enabling tests again, plenty of them fail because they need build output (like mentioned by derivation author) and some of them fail because cache directory creation fails.

Log: https://gist.github.com/mikroskeem/30664296a11091a60b65e71f7429b27a
