From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.20.4-1 -> 1.20.5-0
Date: Fri, 06 Oct 2023 18:44:18 +0000
Message-ID: <259416.c1751246035@nixpkgs.nixlore.dev>
In-Reply-To: <259416@nixpkgs.nixlore.dev>
References: <259416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259416#issuecomment-1751246035
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

retrying ofborg because building failed on `x86_64-linux` due to 
```
Error: unknown error
Caused by:
    [55] Failed sending data to the peer
error: builder for '/nix/store/klnxgja677f1v0zm8ydshy6h9gmxhqf5-forgejo-frontend-1.20.5-0-npm-deps.drv' failed with exit code 1;
       last 10 log lines:
       > node_modules/cytoscape-cose-bilkent
       > node_modules/css-what
       > node_modules/has-flag
       > node_modules/cssesc
       > node_modules/cssstyle
       > node_modules/html-encoding-sniffer
       > Error: unknown error
       >
       > Caused by:
       >     [55] Failed sending data to the peer
       For full logs, run 'nix log /nix/store/klnxgja677f1v0zm8ydshy6h9gmxhqf5-forgejo-frontend-1.20.5-0-npm-deps.drv'.
```

@ofborg test forgejo

(builds fine locally for me)
