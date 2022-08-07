From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zee: init at `0.3.2`
Date: Sun, 07 Aug 2022 14:24:23 +0000
Message-ID: <185449.c1207420150@nixpkgs.nixlore.dev>
In-Reply-To: <185449@nixpkgs.nixlore.dev>
References: <185449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185449#issuecomment-1207420150
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having [revision_changed}(https://github.com/zee-editor/zee/blob/v0.3.2/zee-grammar/src/builder.rs#L94) as false would also skip the git fetch, i think that explains why it builds on darwin but not linux and that should be a better fix then what I said earlier
