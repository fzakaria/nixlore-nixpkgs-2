From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue for zoom-us
Date: Fri, 25 Dec 2020 18:17:48 +0000
Message-ID: <107495.c751278937@nixpkgs.nixlore.dev>
In-Reply-To: <107495@nixpkgs.nixlore.dev>
References: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-751278937
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's most bothering is that there is not much of a difference between the tarball of the working derivation i.e the previous version and the next:
```
[A]=/home/doron/downloads/zoom-working
[B]=/home/doron/downloads/zoom-latest
Usage:   <Enter>/'o'=open,'s'=sync,'q'=quit
Options: 'u'=update,'x'=set excludes,'i'=set ignore,'a'=set args, 'h'=hex mode, 'w'=wrap mode
Diff Args: -r --brief

    Files [A]/translations/de.qm and [B]/translations/de.qm differ
    Files [A]/translations/es.qm and [B]/translations/es.qm differ
    Files [A]/translations/fr.qm and [B]/translations/fr.qm differ
    Files [A]/translations/it.qm and [B]/translations/it.qm differ
    Files [A]/translations/jp.qm and [B]/translations/jp.qm differ
    Files [A]/translations/ko.qm and [B]/translations/ko.qm differ
    Files [A]/translations/ptg.qm and [B]/translations/ptg.qm differ
    Files [A]/translations/ru.qm and [B]/translations/ru.qm differ
    Files [A]/translations/vi.qm and [B]/translations/vi.qm differ
    Files [A]/translations/zh_CN.qm and [B]/translations/zh_CN.qm differ
    Files [A]/translations/zh_TW.qm and [B]/translations/zh_TW.qm differ
==> Files [A]/version.txt and [B]/version.txt differ
    Files [A]/zoom and [B]/zoom differ
    Files [A]/ZoomLauncher and [B]/ZoomLauncher differ
    Only in [A]: config-dump.sh
    Only in [A]: libQt5WaylandCompositor.so
    Only in [A]: libQt5WaylandCompositor.so.5
    Only in [A]: libQt5WaylandCompositor.so.5.12
    Only in [A]: libQt5WaylandCompositor.so.5.12.9
    Only in [A]: zcacert.pem
    Only in [A]: zoom.sh
    Only in [B]: all-libs-for-main-files.txt
    Only in [B]: libfdkaac2.so
    Only in [B]: libQt5QuickControls2.so
    Only in [B]: libQt5QuickControls2.so.5
    Only in [B]: libQt5QuickControls2.so.5.12
    Only in [B]: libQt5QuickControls2.so.5.12.9
    Only in [B]: libQt5QuickTemplates2.so
    Only in [B]: libQt5QuickTemplates2.so.5
    Only in [B]: libQt5QuickTemplates2.so.5.12
    Only in [B]: libQt5QuickTemplates2.so.5.12.9
```
