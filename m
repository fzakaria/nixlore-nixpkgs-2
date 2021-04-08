From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipympl: fix build
Date: Thu, 08 Apr 2021 19:17:06 +0000
Message-ID: <118820.c816084659@nixpkgs.nixlore.dev>
In-Reply-To: <118820@nixpkgs.nixlore.dev>
References: <118820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118820#issuecomment-816084659
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was already upgraded in staging, but it doesn't build. It gives the following error:

```
ModuleNotFoundError: No module named 'jupyter_packaging'
```

Now this PR fixes that issue.
