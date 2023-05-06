From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 22.8.5.29 -> 23.3.1.2823
Date: Sat, 06 May 2023 06:36:38 +0000
Message-ID: <227520.c1537067664@nixpkgs.nixlore.dev>
In-Reply-To: <227520@nixpkgs.nixlore.dev>
References: <227520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227520#issuecomment-1537067664
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple `  CMAKE_CXX_FLAGS = "-wignored-attributes";` doesn't do the trick.

PS: happy for anyone to take over, I don't have much experience with building cmake/C++ projects.
