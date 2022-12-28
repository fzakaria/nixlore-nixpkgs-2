From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwebsockets: use multiple outputs
Date: Wed, 28 Dec 2022 15:36:33 +0000
Message-ID: <205146.c1366739880@nixpkgs.nixlore.dev>
In-Reply-To: <205146@nixpkgs.nixlore.dev>
References: <205146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205146#issuecomment-1366739880
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added another commit that makes the static library build only if `stdenv.hostPlatform.isStatic` holds.
