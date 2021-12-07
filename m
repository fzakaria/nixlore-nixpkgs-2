From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ng: unable to consume documents
Date: Tue, 07 Dec 2021 17:58:48 +0000
Message-ID: <148644.c988149763@nixpkgs.nixlore.dev>
In-Reply-To: <148644@nixpkgs.nixlore.dev>
References: <148644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148644#issuecomment-988149763
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the NixOS test, which also shows the error about creating a thumbnail in its logs, but successfully consumes the documents.

```
machine # [   91.866503] paperless-ng[1365]: convert: FailedToExecuteCommand `'gs' -sstdout=%stderr -dQUIET -dSAFER -dBATCH -dNOPAUSE -dNOPROMPT -dMaxBitmap=500000000 -dAlignToPixels=0 -dGridFitTT=2 '-sDEVICE=pngalpha' -dTextAlphaBits=4 -dGraphicsAlphaBits=4 '-r300x300' -dPrinted=false -dFirstPage=1 -dLastPage=1 '-sOutputFile=/tmp/magick-8hexJUDj3yCg5aNJXw6t4vv_mWLF0ZpO%d' '-f/tmp/magick-ixGlfAl4EaOdhZBYNfNnwM3FDtNPe7Ox' '-f/tmp/magick-_UjB47SMtGub7ajs0AZd5knrXIqeWmtq'' (32512) @ error/ghostscript-private.h/ExecuteGhostscriptCommand/74.
machine # [   91.877319] paperless-ng[1365]: convert: no images defined `/tmp/paperless/paperless-sx2yye1z/convert.png' @ error/convert.c/ConvertImageCommand/3322.
machine # [   91.916058] paperless-ng[1299]: [2021-12-07 17:57:04,838] [WARNING] [paperless.parsing] Thumbnail generation with ImageMagick failed, falling back to ghostscript. Check your /etc/ImageMagick-x/policy.xml!
machine # [   93.621342] paperless-ng[1299]: [2021-12-07 17:57:06,545] [INFO] [paperless.consumer] Document 2005-10-16 webdoc consumption finished
```

I am not sure why it is not working on my machine then.
