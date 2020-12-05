From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/gnome: Port to Markdown
Date: Sat, 05 Dec 2020 07:36:57 +0000
Message-ID: <105284.c739139938@nixpkgs.nixlore.dev>
In-Reply-To: <105284@nixpkgs.nixlore.dev>
References: <105284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105284#issuecomment-739139938
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the two pandoc patches change neighbouring regions and line-based patches cannot handle that. I have rebased the second one onto the first one now that https://github.com/jgm/pandoc/pull/6923 has been merged.
