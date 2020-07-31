From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-fonts: 2019-11-25 -> 2020-07-24
Date: Fri, 31 Jul 2020 16:05:38 +0000
Message-ID: <94293.c667201244@nixpkgs.nixlore.dev>
In-Reply-To: <94293@nixpkgs.nixlore.dev>
References: <94293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94293#issuecomment-667201244
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the zip file downloaded from https://input.fontbureau.com/download/ has not changed its checksum.
![Screenshot from 2020-07-31 13-03-02](https://user-images.githubusercontent.com/1217934/89053879-405cc780-d32e-11ea-9e8b-e7b0d41476ec.png)

After downloading and calculating the checksum I am still getting:

```
$ ls -l /alt/downloads/fonts/Input-Font.zip 
-rw-r--r-- 1 romildo romildo 10032445 Jul 31 12:58 /alt/downloads/fonts/Input-Font.zip

$ nix-prefetch-url --type sha256 file:///alt/downloads/fonts/Input-Font.zip
[9.6 MiB DL]
path is '/nix/store/i5apkkicpip13946f3812xqvilmwz4hq-Input-Font.zip'
10rax2a7vzidcs7kyfg5lv5bwp9i7kvjpdcsd10p0517syijkp3b
```

This is the old checksum already in the nix expression.
