From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdfstudio2022
Date: Mon, 24 Apr 2023 13:29:39 +0000
Message-ID: <221513.c1520164219@nixpkgs.nixlore.dev>
In-Reply-To: <221513@nixpkgs.nixlore.dev>
References: <221513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221513#issuecomment-1520164219
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package had been silently marked as broken. From what I can see, the developers now only provide a deb file for the latest version, see https://kbpdfstudio.qoppa.com/deb-package-installer-for-pdf-studio/

The deb link is https://download.qoppa.com/pdfstudio/PDFStudio_linux64.deb

I guess we should update the link instead of marking the package broken.
