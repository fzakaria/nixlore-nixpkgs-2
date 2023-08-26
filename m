From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis needs options for initrd
Date: Sat, 26 Aug 2023 11:11:27 +0000
Message-ID: <121636.c1694264538@nixpkgs.nixlore.dev>
In-Reply-To: <121636@nixpkgs.nixlore.dev>
References: <121636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121636#issuecomment-1694264538
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still new to this.  Trying to make clevis work for me.  Using this for testing.  Hope someone finds it useful.

```nix
  virtualisation.oci-containers.containers = {
    tang = {
      image = "padhihomelab/tang";
      volumes = ["tangdb:/db"];
      ports = ["9090:8080"]; # expose on 9090
    };
  };
```
