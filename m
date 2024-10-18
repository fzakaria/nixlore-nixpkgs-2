From: "archie-judd" <archie-judd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 18 Oct 2024 10:13:17 +0000
Message-ID: <225743.c2422083914@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2422083914
X-GitHub-Login: archie-judd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this didn't work for me on Thinkpad X1 Carbon 12th Gen, Meteor lake (tried chromium and firefox).
```nix
ipu6 = {
  enable = true;
  platform = "ipu6epmtl";
};
```
