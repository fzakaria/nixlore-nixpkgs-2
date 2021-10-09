From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Sat, 09 Oct 2021 09:13:46 +0000
Message-ID: <100057.c939262659@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-939262659
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakobrs 
> What specifically is the difference between this PR and #117102?

#117102 is adding a new module option to use systemd to start plasma components, which is mostly for convenient since we can already turn it on currently by writing a config file. It does nothing *specific* to wayland but does affect something.

This PR is adding plasma wayland session to display manager so we are able to select and start `Plasma (wayland)` in sddm or etc.
