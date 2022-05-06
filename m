From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Fri, 06 May 2022 05:07:07 +0000
Message-ID: <171656.c1119263828@nixpkgs.nixlore.dev>
In-Reply-To: <171656@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#issuecomment-1119263828
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there was a conflict with #162603 and a GitHub Action did a bad merge in https://github.com/NixOS/nixpkgs/commit/4cab9aed767ddeae393205dc52fbcd9e2782f1d8#diff-1aeab0da45b3afb6688d321042021a2ebad96758fc495d92aaadb50cc9aa22c7R28, adding a second `makeFlags` and breaking the build.
