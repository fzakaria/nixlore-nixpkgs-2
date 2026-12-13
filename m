From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: fix i686 build
Date: Sun, 13 Dec 2026 01:30:15 +0000
Message-ID: <536904.r6316766592@nixpkgs.nixlore.dev>
In-Reply-To: <536904@nixpkgs.nixlore.dev>
References: <536904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536904#pullrequestreview-6316766592
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested on master, but `yaml-cpp` fails to build on 32-bit platforms

With the patch applied it builds successfully on `i686-linux`
