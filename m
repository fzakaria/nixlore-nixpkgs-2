From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Mon, 03 Oct 2022 02:28:51 +0000
Message-ID: <187303.c1264850556@nixpkgs.nixlore.dev>
In-Reply-To: <187303@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#issuecomment-1264850556
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this! However it does not seem to work? (Not sure if it is my environment's issue) I get the following error when click `Calibrate & profile`
```
b'Traceback (most recent call last):\n File "<string>", line 1, in <module> \ n File 
"/nix/store/2qm93yp3zh5vy9dibghzjlxn154sh53f-displaycal-3.9.7/1ib/python3.10/site-packages/DisplayCAL/wxMeasureFrame.py", line 9, in 
<module> \n from DisplayCAL import config\nModuleNotFoundError: No module named \'DlisplayCAL\''
```
(I ran it with `nix run github:NixOS/nixpkgs/68c69155099ad999a5e08a50df7272a39d9b405c#displaycal`)

display in 21.11 channel works fine for me
