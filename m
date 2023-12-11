From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 11 Dec 2023 09:11:32 +0000
Message-ID: <225743.c1849613797@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1849613797
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andresilva Thanks for working on this!

If i have a flake-based system with a non-functioning ipu6 configuration

```nix
  hardware.ipu6 = {
    enable = false;
    platform = "ipu6ep";
  };
```

How would I go about using your nixpkgs branch for the module only, so I can test the changes.

I know how to overlay nixpkgs for packages, but how can I do it for a module :thinking:
