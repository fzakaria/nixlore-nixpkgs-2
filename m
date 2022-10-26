From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvidia-container: remove go from closure
Date: Wed, 26 Oct 2022 23:27:03 +0000
Message-ID: <195873.c1292770616@nixpkgs.nixlore.dev>
In-Reply-To: <195873@nixpkgs.nixlore.dev>
References: <195873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195873#issuecomment-1292770616
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpcloud I've searched though https://github.com/NVIDIA/libnvidia-container/tree/main/pkg

official rpm and deb packages dont list go as runtime dependency, so we should be fine
