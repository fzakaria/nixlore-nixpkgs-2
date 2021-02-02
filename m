From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Tue, 02 Feb 2021 04:44:08 +0000
Message-ID: <107440.c771355995@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#issuecomment-771355995
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems a happy compromise for now then. I wonder if we should add `fetchDeps ? false` to `buildMix` to streamline the process. Maybe plan to have `buildMix` fetch dependencies by default in 21.03, if we can.
