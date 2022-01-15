From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_1_1: fix build on Darwin
Date: Sat, 15 Jan 2022 07:49:53 +0000
Message-ID: <155079.c1013637876@nixpkgs.nixlore.dev>
In-Reply-To: <155079@nixpkgs.nixlore.dev>
References: <155079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155079#issuecomment-1013637876
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is raised only if the file `.version-suffix` exits.
