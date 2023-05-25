From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.tinycc-*: static link by default
Date: Thu, 25 May 2023 04:54:57 +0000
Message-ID: <233718.c1562265291@nixpkgs.nixlore.dev>
In-Reply-To: <233718@nixpkgs.nixlore.dev>
References: <233718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233718#issuecomment-1562265291
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Kaem doesn't parse arguments in the most robust way. It would probably be a C wrapper to do it right. Maybe a port of makeBinaryWrapper would be useful. Perhaps scope for a later PR tho?
