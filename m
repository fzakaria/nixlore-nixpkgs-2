From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeltachat: 1.79.0 -> 1.80.0
Date: Thu, 05 May 2022 23:41:27 +0000
Message-ID: <171695.c1119142144@nixpkgs.nixlore.dev>
In-Reply-To: <171695@nixpkgs.nixlore.dev>
References: <171695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171695#issuecomment-1119142144
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by building with `-L` you should be able to see exactly what command is being run for tests.
It looks like there is one flag that cargo test doesn't like. You can influence flags passed in the check phase with
`cargoTestFlags`
