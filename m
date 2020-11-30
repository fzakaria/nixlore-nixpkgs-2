From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Mon, 30 Nov 2020 11:50:21 +0000
Message-ID: <90152.c735738830@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-735738830
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has since broken for me again:

```
% glxinfo
name of display: :2
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  152 (GLX)
  Minor opcode of failed request:  24 (X_GLXCreateNewContext)
  Value in failed request:  0x0
  Serial number of failed request:  39
  Current serial number in output stream:  40
```
