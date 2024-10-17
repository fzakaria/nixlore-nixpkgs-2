From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 17 Oct 2024 08:09:43 +0000
Message-ID: <225743.c2418857822@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2418857822
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correction: turns out I don't know the architecture of my laptop's CPU

reporting success 🎉 
webcam works in OBS & Chromium, no luck in Firefox
see my previous comment for device info

```nix
ipu6 = {
  enable = true;
  platform = "ipu6epmtl";
};
```
