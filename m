From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing-init.service: error while merging configuration due to api key reset
Date: Tue, 10 Oct 2023 22:57:46 +0000
Message-ID: <260262.c1756404392@nixpkgs.nixlore.dev>
In-Reply-To: <260262@nixpkgs.nixlore.dev>
References: <260262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260262#issuecomment-1756404392
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue with (vm config, that i provided, uses this values too)

```
overrideDevices = false;
overrideFolders = false;
```

So i dont think reverting https://github.com/NixOS/nixpkgs/pull/259259 will help
