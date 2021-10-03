From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VScodium 1.55.0 not working on darwin
Date: Sun, 03 Oct 2021 04:44:54 +0000
Message-ID: <119360.c932862313@nixpkgs.nixlore.dev>
In-Reply-To: <119360@nixpkgs.nixlore.dev>
References: <119360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119360#issuecomment-932862313
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the symlink line in the expr is now 
```
      ln -s "$out/Applications/${longName}.app/Contents/Resources/app/bin/${sourceExecutableName}" $out/bin/${executableName}
```
