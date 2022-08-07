From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zee: init at `0.3.2`
Date: Sun, 07 Aug 2022 14:15:59 +0000
Message-ID: <185449.r1064428860@nixpkgs.nixlore.dev>
In-Reply-To: <185449@nixpkgs.nixlore.dev>
References: <185449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185449#pullrequestreview-1064428860
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ofborg build is failing because the [build script](https://github.com/zee-editor/zee/blob/v0.3.2/zee/build.rs) is trying to [access the internet](https://github.com/zee-editor/zee/blob/v0.3.2/zee-grammar/src/builder.rs#L95), which should be able to be avoided by [setting `ZEE_DISABLE_GRAMMAR_BUILD`](https://github.com/zee-editor/zee/blob/v0.3.2/zee/build.rs#L8), however I'm not sure if this should be disabled, it might need some further patching
