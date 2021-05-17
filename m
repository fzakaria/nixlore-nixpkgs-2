From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime conflict for libpng in ROOT 6.22.08
Date: Mon, 17 May 2021 20:49:15 +0000
Message-ID: <123408.c842628638@nixpkgs.nixlore.dev>
In-Reply-To: <123408@nixpkgs.nixlore.dev>
References: <123408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123408#issuecomment-842628638
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes:
```
root [1] TBrowser a
libpng warning: Application built with libpng-1.2.23 but running with 1.6.37
Warning in <TASImage::GetMask>: No image
libpng warning: Application built with libpng-1.2.23 but running with 1.6.37
Warning in <TASImage::GetMask>: No image
Error in <TGVScrollBar::TGVScrollBar>: arrow_*.xpm not found

 *** Break *** segmentation violation
 Generating stack trace...
 0x00007f5fcdc392c8 in TGListBox::Resize(unsigned int, unsigned int) + 0x38 from /nix/store/qy96xgg4wbl7n38m61bjicisf725mbyx-root-6.22.08/lib/libGui.so
<omitted>
```
