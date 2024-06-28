From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-collector-builder: init at 0.101.0
Date: Fri, 28 Jun 2024 12:10:09 +0000
Message-ID: <258467.c2196769215@nixpkgs.nixlore.dev>
In-Reply-To: <258467@nixpkgs.nixlore.dev>
References: <258467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258467#issuecomment-2196769215
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to require `go` in PATH, but since the user might prefer to control which go binary to use, i consider it fine to not wrap or propagate the go compiler.

LGTM, will squash-merge
