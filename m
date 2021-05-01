From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Sat, 01 May 2021 04:22:34 +0000
Message-ID: <121226.c830528960@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-830528960
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if irrelevant, haven't tried any of these changes here, but with IIRC sway, I don't recall for Plasma Mobile, I had to have the following config snippet:

```
      boot.initrd.kernelModules = [
        # Work around issue where some compositors would fail to take the GPU
        # with "operation not permitted"
        "bochs_drm"
      ];
```

- https://gist.github.com/samueldr/67692b13614a50f0f485e2316bfc7092#file-configuration-nix-L7-L11
