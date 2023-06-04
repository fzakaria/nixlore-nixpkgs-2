From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway does not start with Vulkan renderer on AMD GPU
Date: Sun, 04 Jun 2023 13:51:53 +0000
Message-ID: <229108.c1575577741@nixpkgs.nixlore.dev>
In-Reply-To: <229108@nixpkgs.nixlore.dev>
References: <229108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229108#issuecomment-1575577741
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding:

```
environment.systemPackages = [ pkgs.vulkan-validation-layers ];
```
