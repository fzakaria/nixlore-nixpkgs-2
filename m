From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple: 1.3.2 -> 1.3.10
Date: Mon, 07 Mar 2022 08:16:56 +0000
Message-ID: <162931.r901355298@nixpkgs.nixlore.dev>
In-Reply-To: <162931@nixpkgs.nixlore.dev>
References: <162931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162931#pullrequestreview-901355298
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could we use system gettext in `skytemple-rust` by setting `GETTEXT_SYSTEM` environment variable during build? As expected by gettext-sys crate, see https://github.com/Koka/gettext-rs/tree/master/gettext-sys.
