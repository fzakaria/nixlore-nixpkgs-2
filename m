From: "rail" <rail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Mon, 17 Jan 2022 19:36:32 +0000
Message-ID: <152626.c1014838824@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1014838824
X-GitHub-Login: rail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably this one: https://github.com/bufbuild/buf/blob/63520331f5c01b9f388d787c4e2959a9a299262c/private/buf/bufcli/bufcli.go#L885-L892 -> https://github.com/bufbuild/buf/blob/63520331f5c01b9f388d787c4e2959a9a299262c/private/buf/bufcli/bufcli.go#L533 -> https://github.com/bufbuild/buf/blob/63520331f5c01b9f388d787c4e2959a9a299262c/private/pkg/app/app_unix.go#L79-L81 here it uses `~/.config`.
