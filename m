From: "Uncoded-Jargon" <Uncoded-Jargon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphic Tablet VEIKK Linux Driver
Date: Sun, 09 Oct 2022 08:24:23 +0000
Message-ID: <90581.c1272487198@nixpkgs.nixlore.dev>
In-Reply-To: <90581@nixpkgs.nixlore.dev>
References: <90581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90581#issuecomment-1272487198
X-GitHub-Login: Uncoded-Jargon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the link's dead,  should I just replace the old URL with the updated URL for the `.deb` file?

Update:
Did it might self and changed the URL to this long link:
```
https://veikk.com/image/catalog/Software/new/Linux%EF%BC%88elementary%20OS%E3%80%81Pop%EF%BC%81_OS%E3%80%81Ubuntu%E3%80%81ezgo%E3%80%81debian%E3%80%81mint%E3%80%81mangaro%E3%80%81centOS%E3%80%81Arch%EF%BC%89.zip?v=1660307251
```
I then ran `sudo nixos-rebuild switch` and got this error
```
specified: sha256-UcjWqVcnCPhfaHGFWJc/LmQspSpeU8rfy3U5VJ55sRg=
         got: sha256-v/pvgvJIsaNBVQl+rNbAa8UzjO+fgcq53jnQTTjPhI8=
```
which makes sense since I didn't change the sha256, so after that I edited it to match with the given file and this error popped up:
```
dpkg-deb: error: '/nix/store/qjzzs2vllw5fh6rkz1zni6ar6hydlq51-Linux-EF-BC-88elementary-20OS-E3-80-81Pop-EF-BC-81_OS-E3-80-81Ubuntu-E3-80-81ezgo-E3-80-81debian-E3-80-81mint-E3-80-81mangaro-E3-80-81centOS-E3-80-81Arch-EF-BC-89.zip?v=1660307251' is not a Debian format archive
```
Not sure what to do from here though :<
