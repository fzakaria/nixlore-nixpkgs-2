From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Crash when adding more than 1 user
Date: Fri, 14 Oct 2022 07:45:19 +0000
Message-ID: <195779.c1278618135@nixpkgs.nixlore.dev>
In-Reply-To: <195779@nixpkgs.nixlore.dev>
References: <195779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195779#issuecomment-1278618135
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this can be fixed by passing the `-Ddisable_quic` to `crystal build`.

Source: https://github.com/iv-org/invidious/issues/3344#issuecomment-1278147276
