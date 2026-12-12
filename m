From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: store pinned metadata.json as plain text
Date: Sat, 12 Dec 2026 19:18:54 +0000
Message-ID: <599905.c7658193374@nixpkgs.nixlore.dev>
In-Reply-To: <599905@nixpkgs.nixlore.dev>
References: <599905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599905#issuecomment-7658193374
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not remember why we base64-encoded it in the first place but we might be able to just store the redirect URLs now:

https://gitlab.gnome.org/Infrastructure/extensions-web/-/work_items/137
