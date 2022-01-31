From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: Secrets provided in arguments are exposed to unprivileged users
Date: Mon, 31 Jan 2022 19:57:05 +0000
Message-ID: <156400.c1026152546@nixpkgs.nixlore.dev>
In-Reply-To: <156400@nixpkgs.nixlore.dev>
References: <156400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156400#issuecomment-1026152546
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this an issue when using `envusbst` too? Like would the following be insecure:
```
export SECRET=pass
envsubst -i /nix/store/... -o /var/lib/app/config.yaml
```

Does the act of just setting the secret variable reveal what it is? Or is only revealed when used in command line?
