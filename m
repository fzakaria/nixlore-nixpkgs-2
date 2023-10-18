From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracing-cpp: 1.5.1 -> 1.6.0
Date: Wed, 18 Oct 2023 18:02:19 +0000
Message-ID: <104567.c1769065535@nixpkgs.nixlore.dev>
In-Reply-To: <104567@nixpkgs.nixlore.dev>
References: <104567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104567#issuecomment-1769065535
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is way worse:

Opentracing was essentially abandoned.
It makes few to no sense to keep it.

However, too many files inside Nixpkgs depend on it. I am trying to remove some of them, but others are machine-generated.
