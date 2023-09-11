From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: streamLayeredImage fail with tar creation error in GitHub Action
Date: Mon, 11 Sep 2023 06:01:37 +0000
Message-ID: <251995.c1713219478@nixpkgs.nixlore.dev>
In-Reply-To: <251995@nixpkgs.nixlore.dev>
References: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995#issuecomment-1713219478
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Avimitin It looks like the error is unrelated to `nix` but related to the docker installation.

```
 open /var/lib/docker/tmp/docker-import-3752687489/repositories: no such file or directory
```

I'm not sure why that command fails. I'll try to verify that the tarball can be created using GitHub Actions.

EDIT: I was able to verify that it fails during the build and not when loading the image now.
