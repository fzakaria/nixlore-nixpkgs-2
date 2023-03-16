From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix overriding rust flags on musl
Date: Thu, 16 Mar 2023 18:50:57 +0000
Message-ID: <221413.c1472574314@nixpkgs.nixlore.dev>
In-Reply-To: <221413@nixpkgs.nixlore.dev>
References: <221413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221413#issuecomment-1472574314
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC the former gets merged with `rustflags` from config files, whether the latter does not.

I don't think so — "[Environment variables will take precedence over TOML configuration files.](https://doc.rust-lang.org/cargo/reference/config.html#environment-variables)"
