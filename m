From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paper-note: build failed
Date: Thu, 26 Jan 2023 10:46:54 +0000
Message-ID: <211985.c1404830738@nixpkgs.nixlore.dev>
In-Reply-To: <211985@nixpkgs.nixlore.dev>
References: <211985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211985#issuecomment-1404830738
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override paper-note by adding the following section and it should work fine.
```  
patchPhase = ''
    sed -i 's/1.2.0/1.2.1/g' src/meson.build
'';
```
