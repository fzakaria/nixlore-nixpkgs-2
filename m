From: "drishal" <drishal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp isn't working
Date: Thu, 16 Feb 2023 16:11:05 +0000
Message-ID: <213177.c1433336295@nixpkgs.nixlore.dev>
In-Reply-To: <213177@nixpkgs.nixlore.dev>
References: <213177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213177#issuecomment-1433336295
X-GitHub-Login: drishal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exactly the same issue here, used to work before with just using 
```nix
 environment.systemPackages = with pkgs; [cloudflare-warp];
 systemd.packages = with pkgs; [ cloudflare-warp ];
  ```
  
  Now the systemd service no longer works
