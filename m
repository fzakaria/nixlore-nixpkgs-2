From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.35.0 -> 1.36.1
Date: Sun, 28 Feb 2021 02:17:34 +0000
Message-ID: <114611.c787220951@nixpkgs.nixlore.dev>
In-Reply-To: <114611@nixpkgs.nixlore.dev>
References: <114611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114611#issuecomment-787220951
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last I checked, OR-Tools requires Abseil built with `CMAKE_CXX_STANDARD=17`, so we may need to provide both variants.
