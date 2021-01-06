From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccache: 3.7.12 -> 4.0
Date: Wed, 06 Jan 2021 08:24:06 +0000
Message-ID: <104425.c755157686@nixpkgs.nixlore.dev>
In-Reply-To: <104425@nixpkgs.nixlore.dev>
References: <104425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104425#issuecomment-755157686
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns @MetaDark after https://github.com/NixOS/nixpkgs/pull/104425/commits/82ca111efba63590c65e23019db1c1a6bb7f4bbd commit, `ccacheStdenv` overrides default `extraConfig` from `ccacheWrapper`, so default config is broken and doesn't works.
`ccacheStdenv` should get `extraConfig` from `ccacheWrapper` and it should not override `extraConfig` by `""`
