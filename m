From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GNOME staging updates
Date: Thu, 02 Feb 2023 10:48:39 +0000
Message-ID: <214067.c1413538031@nixpkgs.nixlore.dev>
In-Reply-To: <214067@nixpkgs.nixlore.dev>
References: <214067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214067#issuecomment-1413538031
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build glib
@ofborg build pkgsMusl.glib
@ofborg build pkgsCross.aarch64-multiplatform.glib

---

gi-docgen: Shall we add a short comment to document the toml -> tomlib change for python >= 3.11? :thinking: Something like  

```nix
toml # remove once python311 is the default
```
