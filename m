From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: set LimitNOFILE to 65535
Date: Thu, 14 Apr 2022 08:49:50 +0000
Message-ID: <167866.c1098874016@nixpkgs.nixlore.dev>
In-Reply-To: <167866@nixpkgs.nixlore.dev>
References: <167866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167866#issuecomment-1098874016
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream's recommandation is 65535. See https://github.com/matrix-org/dendrite/blob/3a5e9a0f284eef0fcb94a22035f9ffd2eb65eedf/docs/systemd/monolith-example.service#L16 and https://github.com/matrix-org/dendrite/blob/3a5e9a0f284eef0fcb94a22035f9ffd2eb65eedf/setup/base/sanity_unix.go#L19 .
