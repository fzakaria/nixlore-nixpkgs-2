From: "jaudiger" <jaudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helmPlugins.helm-s3: 0.10.0 -> 0.14.0
Date: Fri, 14 Jul 2023 11:28:52 +0000
Message-ID: <239838.c1635726305@nixpkgs.nixlore.dev>
In-Reply-To: <239838@nixpkgs.nixlore.dev>
References: <239838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239838#issuecomment-1635726305
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed those two packages on a nix-darwin based system relying on unstable channel: "kubernetes-helm" and "kubernetes-helmPlugins.helm-s3".

But I'm not sure how I could take advantage of the helm-s3 plugin package @yurrriq. The following command returned:

```bash
> help plugin list
NAME	VERSION	DESCRIPTION
```

But I was expecting to see the helm-s3 plugin list here, did I mis-interpret something ?
