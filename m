From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyd settings can't remap non alpha keys
Date: Fri, 09 Jun 2023 07:59:40 +0000
Message-ID: <236622.c1584142297@nixpkgs.nixlore.dev>
In-Reply-To: <236622@nixpkgs.nixlore.dev>
References: <236622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236622#issuecomment-1584142297
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a solution where you enter the name of the key instead of the symbol. E.g `equal = "1"`, `minus = "2"`, 
```nix
# remap "+"
shift = {
equal = "1";
};
```
I found names here https://github.com/rvaiya/keyd/blob/2338f11b1ddd81eaddd957de720a3b4279222da0/t/keys.py#L31

Will this be satisfactory for your purposes?
