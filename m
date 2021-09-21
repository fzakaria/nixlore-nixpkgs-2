From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Tue, 21 Sep 2021 16:56:26 +0000
Message-ID: <136214.c924175030@nixpkgs.nixlore.dev>
In-Reply-To: <136214@nixpkgs.nixlore.dev>
References: <136214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136214#issuecomment-924175030
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vroad
> awscli2 has been failing to build on nixpkgs-21.05-darwin as well.
> Is this caused by the same issue as one in nixpkgs-unstable?
>
> https://hydra.nixos.org/build/152940542

I don't think so:
```
ERROR: Could not find a version that satisfies the requirement s3transfer<0.5.0,>=0.4.2 (from awscli) (from versions: none)
ERROR: No matching distribution found for s3transfer<0.5.0,>=0.4.2
builder for '/nix/store/23x78c9qz76qykicf3ra6xyqqzq3fm9g-awscli2-2.2.30.drv' failed with exit code 1
```
