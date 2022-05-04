From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules: simplify overriding
Date: Wed, 04 May 2022 23:01:09 +0000
Message-ID: <171586.c1118009822@nixpkgs.nixlore.dev>
In-Reply-To: <171586@nixpkgs.nixlore.dev>
References: <171586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171586#issuecomment-1118009822
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention behind `finalAllowGoReference` and `finalTags` was to use the default values of the arguments when they are not overridden in the expressions that follow. Otherwise, they would be `null` if referenced via `finalAttrs`.
