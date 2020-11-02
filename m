From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Mon, 02 Nov 2020 22:26:51 +0000
Message-ID: <99968.c720759669@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-720759669
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
echo 'int main(){return 0;}' >a.c ; gcc a.c
```
fails with
```
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
```
