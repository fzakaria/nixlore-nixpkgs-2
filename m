From: "BastianAsmussen" <BastianAsmussen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Docker Desktop
Date: Mon, 09 Dec 2024 23:28:09 +0000
Message-ID: <228972.c2529777192@nixpkgs.nixlore.dev>
In-Reply-To: <228972@nixpkgs.nixlore.dev>
References: <228972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228972#issuecomment-2529777192
X-GitHub-Login: BastianAsmussen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I just wanted to say that I recently added the Docker Init CLI to nixpkgs (see #356191), it can be enabled by overriding the `docker` package like so:
```nix
docker.override {
  initSupport = true;
};
```

Felt like it might be relevant since it's shipped with Docker Desktop and was the only reason I needed Docker Desktop. :)
