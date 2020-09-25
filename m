From: "hongchangwu" <hongchangwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-merlin-reader: init at 3.4.0
Date: Fri, 25 Sep 2020 00:53:10 +0000
Message-ID: <98603.c698661617@nixpkgs.nixlore.dev>
In-Reply-To: <98603@nixpkgs.nixlore.dev>
References: <98603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98603#issuecomment-698661617
X-GitHub-Login: hongchangwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a look at the [protocol](https://github.com/ocaml/merlin/pull/1123/files#diff-863c5bb589519042022866edeaceca55), it uses `csexp` for serialization/de-serialization so should be independent of the version of OCaml used.
