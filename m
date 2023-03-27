From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Mon, 27 Mar 2023 23:22:48 +0000
Message-ID: <221862.c1485990112@nixpkgs.nixlore.dev>
In-Reply-To: <221862@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#issuecomment-1485990112
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a package attempts to build native bindings, it fails as gcc/g++ is not available

Also ppm cli is not exposed as it's own command in path, that would be nice to have
