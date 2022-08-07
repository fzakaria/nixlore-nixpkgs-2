From: "booklearner" <booklearner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zee: init at `0.3.2`
Date: Sun, 07 Aug 2022 22:41:56 +0000
Message-ID: <185449.c1207499051@nixpkgs.nixlore.dev>
In-Reply-To: <185449@nixpkgs.nixlore.dev>
References: <185449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185449#issuecomment-1207499051
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied feedback, and I've actually disabled installing grammars at build time, since this is something that takes into account a user configuration (choosing which grammars to install) I think it's preferable to leave that up to the user

i.e. https://github.com/zee-editor/zee/tree/v0.3.2#syntax-highlighting
```
zee --build
```
