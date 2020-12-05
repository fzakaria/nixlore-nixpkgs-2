From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/firefox: correct manual generation
Date: Sat, 05 Dec 2020 10:07:38 +0000
Message-ID: <105955.c739158120@nixpkgs.nixlore.dev>
In-Reply-To: <105955@nixpkgs.nixlore.dev>
References: <105955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105955#issuecomment-739158120
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DocBook requires unique `id`s across the whole `book`. Pandoc will generate an `id` from the heading when one is not explicitly provided and since pandoc works on file level, it will gladly generate a duplicate `id`.
