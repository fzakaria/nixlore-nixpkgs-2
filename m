From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix cross-compilation, enable strictDeps
Date: Sat, 18 Sep 2021 11:34:39 +0000
Message-ID: <138303.c922262966@nixpkgs.nixlore.dev>
In-Reply-To: <138303@nixpkgs.nixlore.dev>
References: <138303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138303#issuecomment-922262966
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's cmocka that doesn't build properly. Ideally it would be good if we didn't need that as a dependency at all, only for the tests. Maybe gating the --enable-integration works?
