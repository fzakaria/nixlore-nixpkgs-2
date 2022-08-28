From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix glibc locales on cross endian
Date: Sun, 28 Aug 2022 19:51:45 +0000
Message-ID: <188381.c1229540897@nixpkgs.nixlore.dev>
In-Reply-To: <188381@nixpkgs.nixlore.dev>
References: <188381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188381#issuecomment-1229540897
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general diff looks ok, but I don't really like that sed call being abused to add 'make flags'. Maybe it could be split out somehow?
