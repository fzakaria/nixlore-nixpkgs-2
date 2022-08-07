From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "docker-compose build" fails due to networking issue, "docker build" is fine
Date: Sun, 07 Aug 2022 10:57:29 +0000
Message-ID: <185418.c1207381538@nixpkgs.nixlore.dev>
In-Reply-To: <185418@nixpkgs.nixlore.dev>
References: <185418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185418#issuecomment-1207381538
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try building the image with BuildKit enabled?

(e.g. `DOCKER_BUILDKIT=1 docker build .`)
