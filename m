From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker run --add-host=NAME:host-gateway does not work
Date: Mon, 17 Feb 2025 10:04:27 +0000
Message-ID: <211124.c2662621882@nixpkgs.nixlore.dev>
In-Reply-To: <211124@nixpkgs.nixlore.dev>
References: <211124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211124#issuecomment-2662621882
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, `ip link` does not list `docker0`. This is my docker config:

```nix
virtualisation.docker.rootless = {
  enable = true;
  package = pkgs.docker_26;
  setSocketVariable = true;
};
```

Do I need to set any additional options?
