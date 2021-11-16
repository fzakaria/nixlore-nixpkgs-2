From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemget: init at 1.8.0
Date: Tue, 16 Nov 2021 18:32:04 +0000
Message-ID: <146066.r807689434@nixpkgs.nixlore.dev>
In-Reply-To: <146066@nixpkgs.nixlore.dev>
References: <146066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146066#pullrequestreview-807689434
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/146066#issuecomment-970552915)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-146066]$ ./results/gemget/bin/gemget 
Usage of ./results/gemget/bin/gemget:
  -e, --add-extension          Add .gmi extensions to gemini files that don't have it, like directories.
                               
      --cert string            Path to a PEM encoded TLS client certificate to be sent with the request.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
