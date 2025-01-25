From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.apache-beam` build failure on x86_64-linux as of `cf73a86c`
Date: Sat, 25 Jan 2025 22:24:39 +0000
Message-ID: <248445.c2614118760@nixpkgs.nixlore.dev>
In-Reply-To: <248445@nixpkgs.nixlore.dev>
References: <248445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248445#issuecomment-2614118760
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using latest from upstream (2.62.0) without the patch for dill, the error is
```bash
 RuntimeError: Could not locate yaml docs in /build/source/website/www/site/content/en/documentation/sdks or /build/source/sdks/python/apache_beam/yaml/docs.
``` 
[Diff for reference](https://github.com/user-attachments/files/18548233/beam-diff.txt)
@ndl if you have any idea, that would be great !
